import Flutter
import UIKit
import Vision
import ImageIO
import CoreImage

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var labelOcrChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(name: "dermosense/label_ocr", binaryMessenger: engineBridge.applicationRegistrar.messenger())
    labelOcrChannel = channel
    channel.setMethodCallHandler { call, result in
      guard call.method == "readText" || call.method == "cutoutProduct" else { result(FlutterMethodNotImplemented); return }
      guard let bytes = call.arguments as? FlutterStandardTypedData,
            bytes.data.count <= 1572864,
            let image = UIImage(data: bytes.data), let cgImage = image.cgImage else {
        result(FlutterError(code: "invalid_image", message: "Etiket fotoğrafı okunamadı.", details: nil)); return
      }
      let orientation: CGImagePropertyOrientation
      switch image.imageOrientation {
      case .up: orientation = .up
      case .down: orientation = .down
      case .left: orientation = .left
      case .right: orientation = .right
      case .upMirrored: orientation = .upMirrored
      case .downMirrored: orientation = .downMirrored
      case .leftMirrored: orientation = .leftMirrored
      case .rightMirrored: orientation = .rightMirrored
      @unknown default: orientation = .up
      }
      if call.method == "cutoutProduct" {
        DispatchQueue.global(qos: .userInitiated).async {
          let jpeg = ProductCutout.cutOut(cgImage, orientation: orientation)
          DispatchQueue.main.async { result(jpeg.map { FlutterStandardTypedData(bytes: $0) }) }
        }
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        let request = VNRecognizeTextRequest()
        request.recognitionLevel = .accurate
        // INCI names must not be silently changed into dictionary words.
        request.usesLanguageCorrection = false
        request.recognitionLanguages = ["en-US"]
        do {
          try VNImageRequestHandler(cgImage: cgImage, orientation: orientation).perform([request])
          let candidates = (request.results ?? []).compactMap { $0.topCandidates(1).first }
          let text = candidates.map { $0.string }.joined(separator: "\n")
          let uncertain = candidates.isEmpty || candidates.contains { $0.confidence < 0.7 }
          DispatchQueue.main.async { result(["text": String(text.prefix(20000)), "uncertain": uncertain]) }
        } catch {
          DispatchQueue.main.async { result(FlutterError(code: "ocr_failed", message: "Etiket metni okunamadı.", details: nil)) }
        }
      }
    }
  }
}


enum ProductCutout {
  // Bitmap rows from CIContext.render(toBitmap:) start at the top of the image.
  struct Grid { let w: Int; let h: Int; var v: [UInt8] }

  static func grid(_ image: CIImage, _ w: Int, _ h: Int, _ context: CIContext) -> Grid {
    let e = image.extent
    let scaled = image.transformed(by: CGAffineTransform(translationX: -e.minX, y: -e.minY))
      .transformed(by: CGAffineTransform(scaleX: CGFloat(w) / e.width, y: CGFloat(h) / e.height))
    var bytes = [UInt8](repeating: 0, count: w * h)
    context.render(scaled, toBitmap: &bytes, rowBytes: w, bounds: CGRect(x: 0, y: 0, width: w, height: h), format: .L8, colorSpace: nil)
    return Grid(w: w, h: h, v: bytes)
  }

  // Draws Vision-normalized shapes (origin bottom-left) into a w×h mask.
  static func drawMask(_ w: Int, _ h: Int, _ draw: (CGContext) -> Void) -> CIImage? {
    guard let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w, space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGImageAlphaInfo.none.rawValue) else { return nil }
    ctx.setFillColor(gray: 0, alpha: 1); ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
    ctx.setFillColor(gray: 1, alpha: 1); ctx.setStrokeColor(gray: 1, alpha: 1); ctx.setLineCap(.round)
    draw(ctx)
    return ctx.makeImage().map { CIImage(cgImage: $0) }
  }

  // Finger and palm regions from the hand skeleton, thick enough to cover the skin.
  static func drawHands(_ hands: [VNHumanHandPoseObservation], _ ctx: CGContext, _ w: Int, _ h: Int, widthFactor: CGFloat = 0.32) {
    for hand in hands {
      guard let points = try? hand.recognizedPoints(.all) else { continue }
      func p(_ j: VNHumanHandPoseObservation.JointName) -> CGPoint? {
        guard let q = points[j], q.confidence > 0.3 else { return nil }
        return CGPoint(x: q.location.x * CGFloat(w), y: q.location.y * CGFloat(h))
      }
      let wrist = p(.wrist), middle = p(.middleMCP)
      let palm = (wrist != nil && middle != nil) ? hypot(wrist!.x - middle!.x, wrist!.y - middle!.y) : CGFloat(max(w, h)) * 0.08
      ctx.setLineWidth(max(palm * widthFactor, 3))
      let chains: [[VNHumanHandPoseObservation.JointName]] = [
        [.wrist, .thumbCMC, .thumbMP, .thumbIP, .thumbTip], [.wrist, .indexMCP, .indexPIP, .indexDIP, .indexTip],
        [.wrist, .middleMCP, .middlePIP, .middleDIP, .middleTip], [.wrist, .ringMCP, .ringPIP, .ringDIP, .ringTip],
        [.wrist, .littleMCP, .littlePIP, .littleDIP, .littleTip]]
      for chain in chains {
        let pts = chain.compactMap(p)
        guard pts.count >= 2 else { continue }
        ctx.beginPath(); ctx.addLines(between: pts); ctx.strokePath()
      }
      // Palm: polygon wrist → finger bases.
      let palmPts = [.wrist, .thumbCMC, .indexMCP, .middleMCP, .ringMCP, .littleMCP].compactMap(p)
      if palmPts.count >= 3 { ctx.beginPath(); ctx.addLines(between: palmPts); ctx.closePath(); ctx.fillPath() }
    }
  }

  static func lab(_ r: UInt8, _ g: UInt8, _ b: UInt8) -> (Double, Double, Double) {
    func lin(_ c: UInt8) -> Double { let v = Double(c) / 255; return v <= 0.04045 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4) }
    let R = lin(r), G = lin(g), B = lin(b)
    let x = (0.4124 * R + 0.3576 * G + 0.1805 * B) / 0.95047, y = 0.2126 * R + 0.7152 * G + 0.0722 * B, z = (0.0193 * R + 0.1192 * G + 0.9505 * B) / 1.08883
    func f(_ t: Double) -> Double { t > 0.008856 ? cbrt(t) : 7.787 * t + 16 / 116 }
    return (116 * f(y) - 16, 500 * (f(x) - f(y)), 200 * (f(y) - f(z)))
  }

  // The hand's skin: the person's own skin colour is sampled at the detected hand joints, then grown
  // over neighbouring cells of a similar colour inside the subject. A label of another colour, or the
  // bottle's edge between label and fingers, stops the growth, so the product is not eaten.
  static func skinRegion(_ hands: [VNHumanHandPoseObservation], source: CIImage, extent: CGRect, inside subject: Grid, text: [CGRect], gw: Int, gh: Int, context: CIContext) -> CIImage? {
    // Printed text is always on the product: those cells are never removed and stop the growth.
    var barrier = [Bool](repeating: false, count: gw * gh)
    for box in text {
      let b = box.insetBy(dx: -box.width * 0.1, dy: -box.height * 0.25)
      let x0 = max(0, Int(b.minX * CGFloat(gw))), x1 = min(gw - 1, Int(b.maxX * CGFloat(gw)))
      let r0 = max(0, gh - 1 - Int(b.maxY * CGFloat(gh))), r1 = min(gh - 1, gh - 1 - Int(b.minY * CGFloat(gh)))
      if x0 <= x1 && r0 <= r1 { for row in r0...r1 { for x in x0...x1 { barrier[row * gw + x] = true } } }
    }
    var rgba = [UInt8](repeating: 0, count: gw * gh * 4)
    let scaled = source.transformed(by: CGAffineTransform(translationX: -extent.minX, y: -extent.minY))
      .transformed(by: CGAffineTransform(scaleX: CGFloat(gw) / extent.width, y: CGFloat(gh) / extent.height))
    context.render(scaled, toBitmap: &rgba, rowBytes: gw * 4, bounds: CGRect(x: 0, y: 0, width: gw, height: gh), format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB))
    var labs = [(Double, Double, Double)](repeating: (0, 0, 0), count: gw * gh)
    for i in 0..<(gw * gh) { labs[i] = lab(rgba[i * 4], rgba[i * 4 + 1], rgba[i * 4 + 2]) }
    func skinish(_ i: Int) -> Bool {
      let r = Double(rgba[i * 4]), g = Double(rgba[i * 4 + 1]), b = Double(rgba[i * 4 + 2])
      let cb = 128 - 0.168736 * r - 0.331264 * g + 0.5 * b, cr = 128 + 0.5 * r - 0.418688 * g - 0.081312 * b
      return cr >= 130 && cr <= 185 && cb >= 75 && cb <= 135 && r > b && labs[i].0 > 20
    }
    // Confident joints first; weaker ones only when the hand was detected with low confidence.
    var seeds: [Int] = []
    for threshold: Float in [0.5, 0.3, 0.1] where seeds.count < 6 {
      seeds = []
      for hand in hands {
        guard let points = try? hand.recognizedPoints(.all) else { continue }
        for (_, q) in points where q.confidence > threshold {
          let x = Int(q.location.x * CGFloat(gw)), row = gh - 1 - Int(q.location.y * CGFloat(gh))
          for dy in -1...1 { for dx in -1...1 {
            let nx = x + dx, ny = row + dy
            guard nx >= 0, ny >= 0, nx < gw, ny < gh else { continue }
            let i = ny * gw + nx
            if skinish(i) && !barrier[i] { seeds.append(i) }
          } }
        }
      }
    }
    guard seeds.count >= 6 else { return nil }
    // Median skin colour, robust to joints that Vision placed on the product.
    func median(_ v: [Double]) -> Double { let s = v.sorted(); return s[s.count / 2] }
    let skin = (median(seeds.map { labs[$0].0 }), median(seeds.map { labs[$0].1 }), median(seeds.map { labs[$0].2 }))
    // Chroma matters most; lightness varies with shading on fingers.
    func close(_ i: Int) -> Bool {
      let c = labs[i]
      let dc = hypot(c.1 - skin.1, c.2 - skin.2), dl = abs(c.0 - skin.0)
      return dc < 11 && dl < 32
    }
    var mask = [UInt8](repeating: 0, count: gw * gh)
    var stack = seeds.filter { close($0) && !barrier[$0] }
    for i in stack { mask[i] = 255 }
    while let i = stack.popLast() {
      let x = i % gw, row = i / gw
      for (nx, ny) in [(x - 1, row), (x + 1, row), (x, row - 1), (x, row + 1)] where nx >= 0 && ny >= 0 && nx < gw && ny < gh {
        let j = ny * gw + nx
        if mask[j] == 0 && !barrier[j] && subject.v[j] >= 128 && close(j) { mask[j] = 255; stack.append(j) }
      }
    }
    // Grow by one cell so finger edges go too.
    var grown = mask
    for i in 0..<(gw * gh) where mask[i] == 255 {
      let x = i % gw, row = i / gw
      for (nx, ny) in [(x - 1, row), (x + 1, row), (x, row - 1), (x, row + 1)] where nx >= 0 && ny >= 0 && nx < gw && ny < gh && !barrier[ny * gw + nx] { grown[ny * gw + nx] = 255 }
    }
    guard let provider = CGDataProvider(data: Data(grown) as CFData),
          let cg = CGImage(width: gw, height: gh, bitsPerComponent: 8, bitsPerPixel: 8, bytesPerRow: gw, space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue), provider: provider, decode: nil, shouldInterpolate: false, intent: .defaultIntent) else { return nil }
    return CIImage(cgImage: cg)
  }

  // Products have straight sides. Along the product's long axis, slices where the hand was are
  // trimmed to the width of the nearest clean slices, so fingers sticking out at the sides go.
  static func trimToProductWidth(_ cells: Set<Int>, touched: [Bool], original: Grid, gw: Int, gh: Int) -> Grid {
    var out = Grid(w: gw, h: gh, v: [UInt8](repeating: 0, count: gw * gh))
    let pts = cells.map { (Double($0 % gw), Double($0 / gw), $0) }
    guard pts.count > 30 else { for i in cells { out.v[i] = 255 }; return out }
    let mx = pts.reduce(0) { $0 + $1.0 } / Double(pts.count), my = pts.reduce(0) { $0 + $1.1 } / Double(pts.count)
    var sxx = 0.0, syy = 0.0, sxy = 0.0
    for p in pts { let dx = p.0 - mx, dy = p.1 - my; sxx += dx * dx; syy += dy * dy; sxy += dx * dy }
    let angle = 0.5 * atan2(2 * sxy, sxx - syy)
    let ax = cos(angle), ay = sin(angle)
    let proj = pts.map { (u: Int((($0.0 - mx) * ax + ($0.1 - my) * ay).rounded()), v: -($0.0 - mx) * ay + ($0.1 - my) * ax, i: $0.2) }
    let us = proj.map { $0.u }
    let u0 = us.min()!, n = us.max()! - u0 + 1
    var lo = [Double](repeating: .infinity, count: n), hi = [Double](repeating: -.infinity, count: n), dirty = [Bool](repeating: false, count: n)
    for p in proj { let k = p.u - u0; lo[k] = min(lo[k], p.v); hi[k] = max(hi[k], p.v) }
    // A slice is dirty when the hand was removed next to it.
    for i in 0..<(gw * gh) where touched[i] {
      let u = Int(((Double(i % gw) - mx) * ax + (Double(i / gw) - my) * ay).rounded()) - u0
      let a = max(0, u - 1), b = min(n - 1, u + 1)
      if a <= b { for k in a...b { dirty[k] = true } }
    }
    let clean = (0..<n).filter { !dirty[$0] && lo[$0].isFinite }
    guard clean.count >= max(3, n / 8), clean.count < n else { for i in cells { out.v[i] = 255 }; return out }
    // The side away from the hand is never touched, so its edge is a reliable straight line.
    // Fit that line and draw the hand side at the product's width from it.
    var handV = 0.0, handN = 0.0
    for i in 0..<(gw * gh) where touched[i] { handV += -(Double(i % gw) - mx) * ay + (Double(i / gw) - my) * ax; handN += 1 }
    let mid = clean.map { (lo[$0] + hi[$0]) / 2 }.reduce(0, +) / Double(clean.count)
    let handHigh = handN > 0 && handV / handN > mid
    let rows = (0..<n).filter { lo[$0].isFinite }
    func fit(_ ks: [Int]) -> (Double, Double) {
      let e = ks.map { handHigh ? lo[$0] : hi[$0] }, m = Double(ks.count)
      let ku = ks.map(Double.init), kx = ku.reduce(0, +) / m, ey = e.reduce(0, +) / m
      var sk = 0.0, se = 0.0
      for (x, y) in zip(ku, e) { sk += (x - kx) * (x - kx); se += (x - kx) * (y - ey) }
      let slope = sk > 0 ? se / sk : 0
      return (ey - slope * kx, slope)
    }
    // Rounded caps and bottoms are not part of the straight side: fit the middle, then refit on
    // the slices that agree with it.
    let body = rows.filter { $0 >= n * 8 / 100 && $0 <= n * 92 / 100 }
    var near = body.isEmpty ? rows : body
    var line = fit(near)
    for _ in 0..<3 {
      let agree = near.filter { abs((handHigh ? lo[$0] : hi[$0]) - (line.0 + line.1 * Double($0))) <= 2 }
      guard agree.count >= 3 else { break }
      near = agree; line = fit(near)
    }
    near = body.filter { abs((handHigh ? lo[$0] : hi[$0]) - (line.0 + line.1 * Double($0))) <= 2 }
    let widths = clean.map { hi[$0] - lo[$0] }.sorted()
    let width = widths[widths.count - 1]
    let straight = near.count >= max(3, body.count / 2)
    // Dirty slices take the clean neighbours' straight edges. Inside them every cell of the
    // product's own mask comes back, so a skin-coloured label the hand removal ate is restored.
    for i in 0..<(gw * gh) where original.v[i] >= 128 {
      let x = Double(i % gw) - mx, y = Double(i / gw) - my
      let k = Int((x * ax + y * ay).rounded()) - u0
      guard k >= 0, k < n, lo[k].isFinite || dirty[k] else { continue }
      if !dirty[k] { if cells.contains(i) { out.v[i] = 255 }; continue }
      let v = -x * ay + y * ax
      if straight {
        let edge = line.0 + line.1 * Double(k)
        // Width from the nearest clean slices, so a tapering tube keeps its taper.
        let below = clean.last { $0 < k }, above = clean.first { $0 > k }
        let w: Double
        if let b0 = below, let a0 = above {
          let t = Double(k - b0) / Double(a0 - b0)
          w = (hi[b0] - lo[b0]) * (1 - t) + (hi[a0] - lo[a0]) * t
        } else { let r = (below ?? above)!; w = hi[r] - lo[r] }
        let inside = handHigh ? (v >= edge - 0.5 && v <= edge + w + 0.5) : (v <= edge + 0.5 && v >= edge - w - 0.5)
        if inside { out.v[i] = 255 }
        continue
      }
      let below = clean.last { $0 < k }, above = clean.first { $0 > k }
      let refs = [below, above].compactMap { $0 }
      // The wider neighbour: a cap above a bottle must not narrow the bottle's body.
      let ref = refs.max { (hi[$0] - lo[$0]) < (hi[$1] - lo[$1]) }!
      let centre = refs.map { (lo[$0] + hi[$0]) / 2 }.reduce(0, +) / Double(refs.count)
      let half = (hi[ref] - lo[ref]) / 2 + 0.5
      if abs(-x * ay + y * ax - centre) <= half { out.v[i] = 255 }
    }
    return out
  }

  // Largest 4-connected region of cells ≥ 128; returns its cells and bounding box (rows from top).
  static func largestRegion(_ g: Grid) -> (cells: Set<Int>, minX: Int, maxX: Int, minRow: Int, maxRow: Int)? {
    var seen = [Bool](repeating: false, count: g.w * g.h)
    var best: [Int] = []
    for start in 0..<(g.w * g.h) where g.v[start] >= 128 && !seen[start] {
      var stack = [start], region: [Int] = []; seen[start] = true
      while let i = stack.popLast() {
        region.append(i)
        let x = i % g.w, y = i / g.w
        for (nx, ny) in [(x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)] where nx >= 0 && ny >= 0 && nx < g.w && ny < g.h {
          let j = ny * g.w + nx
          if !seen[j] && g.v[j] >= 128 { seen[j] = true; stack.append(j) }
        }
      }
      if region.count > best.count { best = region }
    }
    guard !best.isEmpty else { return nil }
    let xs = best.map { $0 % g.w }, ys = best.map { $0 / g.w }
    return (Set(best), xs.min()!, xs.max()!, ys.min()!, ys.max()!)
  }

  // Only the product, on white: the background, hands, arms and other objects are removed.
  static func cutOut(_ cgImage: CGImage, orientation: CGImagePropertyOrientation) -> Data? {
    guard #available(iOS 17.0, macOS 14.0, *) else { return nil }
    let handler = VNImageRequestHandler(cgImage: cgImage, orientation: orientation)
    let foreground = VNGenerateForegroundInstanceMaskRequest()
    let hands = VNDetectHumanHandPoseRequest(); hands.maximumHandCount = 2
    let text = VNDetectTextRectanglesRequest()
    do { try handler.perform([foreground, hands, text]) } catch { return nil }
    guard let observation = foreground.results?.first, !observation.allInstances.isEmpty else { return nil }
    let context = CIContext()
    let source = CIImage(cgImage: cgImage).oriented(orientation)
    let extent = source.extent
    let side = 256
    let gw = extent.width >= extent.height ? side : max(Int(CGFloat(side) * extent.width / extent.height), 16)
    let gh = extent.width >= extent.height ? max(Int(CGFloat(side) * extent.height / extent.width), 16) : side

    var removals: [CIImage?] = []

    // The product is the instance that carries the label text; chosen before anything is removed,
    // so a hand that Vision merged with the product cannot change the choice.
    let textBoxes = (text.results ?? []).map { $0.boundingBox }
    func textCells(_ g: Grid) -> [Int] {
      textBoxes.compactMap { box in
        let cx = Int(box.midX * CGFloat(gw)), row = gh - 1 - Int(box.midY * CGFloat(gh))
        guard cx >= 0, cx < gw, row >= 0, row < gh else { return nil }
        let i = row * gw + cx
        return g.v[i] >= 128 ? i : nil
      }
    }
    var bestInstance: Int?, bestScore = -1.0, bestGrid: Grid?
    for instance in observation.allInstances {
      guard let buffer = try? observation.generateScaledMaskForImage(forInstances: [instance], from: handler) else { continue }
      let g = grid(CIImage(cvPixelBuffer: buffer), gw, gh, context)
      let cells = g.v.reduce(0) { $0 + ($1 >= 128 ? 1 : 0) }
      let area = Double(cells) / Double(gw * gh)
      guard area >= 0.01 else { continue }
      var textArea = 0.0
      for box in textBoxes {
        let cx = Int(box.midX * CGFloat(gw)), row = gh - 1 - Int(box.midY * CGFloat(gh))
        if cx >= 0, cx < gw, row >= 0, row < gh, g.v[row * gw + cx] >= 128 { textArea += Double(box.width * box.height) }
      }
      var sx = 0.0, sy = 0.0
      for i in 0..<g.v.count where g.v[i] >= 128 { sx += Double(i % gw); sy += Double(i / gw) }
      let dist = hypot(sx / Double(cells) / Double(gw) - 0.5, sy / Double(cells) / Double(gh) - 0.5)
      let score = textArea * 1000 + (1 - dist) + area * 0.5
      if score > bestScore { bestScore = score; bestInstance = instance; bestGrid = g }
    }
    guard let chosen = bestInstance, let original = bestGrid else { return nil }
    let originalCells = original.v.reduce(0) { $0 + ($1 >= 128 ? 1 : 0) }
    let originalText = textCells(original)
    if let found = hands.results, !found.isEmpty, let skin = skinRegion(found, source: source, extent: extent, inside: original, text: textBoxes, gw: gw, gh: gh, context: context) {
      removals.append(skin)
    }
    removals.append(nil)

    // Use the strongest removal that keeps the product: most of its area and its label text.
    var removal: CIImage?, region: (cells: Set<Int>, minX: Int, maxX: Int, minRow: Int, maxRow: Int)?
    for candidate in removals {
      var g = original
      if let candidate {
        let r = grid(candidate, gw, gh, context)
        for i in 0..<g.v.count where r.v[i] >= 100 { g.v[i] = 0 }
      }
      guard let found = largestRegion(g) else { continue }
      let kept = Double(found.cells.count) / Double(max(originalCells, 1))
      let textKept = originalText.isEmpty ? 1.0 : Double(originalText.filter { found.cells.contains($0) }.count) / Double(originalText.count)
      if candidate == nil || (kept >= 0.15 && textKept >= 0.8) { removal = candidate; region = found; break }
    }
    guard var region else { return nil }
    var straightEdges = false
    if let removal {
      let removedGrid = grid(removal, gw, gh, context)
      let touched = (0..<(gw * gh)).map { removedGrid.v[$0] >= 100 && original.v[$0] >= 128 }
      if let trimmed = largestRegion(trimToProductWidth(region.cells, touched: touched, original: original, gw: gw, gh: gh)),
         Double(trimmed.cells.count) >= Double(region.cells.count) * 0.6 { region = trimmed; straightEdges = true }
    }
    let share = Double(region.cells.count) / Double(gw * gh)
    guard share >= 0.01, share <= 0.95 else { return nil }

    // Full-resolution mask: chosen instance minus the accepted removal, cropped to the product region.
    guard let instanceBuffer = try? observation.generateScaledMaskForImage(forInstances: [chosen], from: handler) else { return nil }
    var mask = CIImage(cvPixelBuffer: instanceBuffer)
    let me = mask.extent
    mask = mask.transformed(by: CGAffineTransform(scaleX: extent.width / me.width, y: extent.height / me.height)).transformed(by: CGAffineTransform(translationX: extent.minX, y: extent.minY))
    if let removal, !straightEdges {
      let up = removal.transformed(by: CGAffineTransform(scaleX: extent.width / CGFloat(gw), y: extent.height / CGFloat(gh)))
        .transformed(by: CGAffineTransform(translationX: extent.minX, y: extent.minY))
        .applyingGaussianBlur(sigma: 2).cropped(to: extent)
      let keep = up.applyingFilter("CIColorInvert")
      mask = mask.applyingFilter("CIMultiplyCompositing", parameters: [kCIInputBackgroundImageKey: keep])
    }
    // Keep only the product's own connected piece: loose fingertip fragments are dropped.
    var piece = [UInt8](repeating: 0, count: gw * gh)
    for i in region.cells { piece[i] = 255 }
    var grownPiece = piece
    for i in region.cells {
      let x = i % gw, row = i / gw
      for dy in -1...1 { for dx in -1...1 {
        let nx = x + dx, ny = row + dy
        if nx >= 0, ny >= 0, nx < gw, ny < gh { grownPiece[ny * gw + nx] = 255 }
      } }
    }
    if let provider = CGDataProvider(data: Data(grownPiece) as CFData),
       let cg = CGImage(width: gw, height: gh, bitsPerComponent: 8, bitsPerPixel: 8, bytesPerRow: gw, space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue), provider: provider, decode: nil, shouldInterpolate: false, intent: .defaultIntent) {
      let pieceMask = CIImage(cgImage: cg)
        .transformed(by: CGAffineTransform(scaleX: extent.width / CGFloat(gw), y: extent.height / CGFloat(gh)))
        .transformed(by: CGAffineTransform(translationX: extent.minX, y: extent.minY))
        .applyingGaussianBlur(sigma: 1.5).cropped(to: extent)
      mask = mask.applyingFilter("CIMultiplyCompositing", parameters: [kCIInputBackgroundImageKey: pieceMask])
    }
    let cellW = extent.width / CGFloat(gw), cellH = extent.height / CGFloat(gh)
    let crop = CGRect(x: extent.minX + CGFloat(region.minX) * cellW,
                      y: extent.minY + CGFloat(gh - 1 - region.maxRow) * cellH,
                      width: CGFloat(region.maxX - region.minX + 1) * cellW,
                      height: CGFloat(region.maxRow - region.minRow + 1) * cellH).intersection(extent)
    let white = CIImage(color: CIColor(red: 1, green: 1, blue: 1)).cropped(to: extent)
    var product = source.applyingFilter("CIBlendWithMask", parameters: [kCIInputBackgroundImageKey: white, kCIInputMaskImageKey: mask.cropped(to: extent)]).cropped(to: crop)

    let longest: CGFloat = 900
    let scale = min(1, longest / max(crop.width, crop.height))
    product = product.transformed(by: CGAffineTransform(translationX: -crop.minX, y: -crop.minY)).transformed(by: CGAffineTransform(scaleX: scale, y: scale))
    let size = product.extent.size
    let pad = max(size.width, size.height) * 0.08
    let canvas = CGRect(x: 0, y: 0, width: (size.width + pad * 2).rounded(), height: (size.height + pad * 2).rounded())
    let composed = product.transformed(by: CGAffineTransform(translationX: pad, y: pad)).composited(over: CIImage(color: CIColor(red: 1, green: 1, blue: 1)).cropped(to: canvas)).cropped(to: canvas)
    guard let space = CGColorSpace(name: CGColorSpace.sRGB) else { return nil }
    for quality in [0.85, 0.7, 0.55] {
      let options = [CIImageRepresentationOption(rawValue: kCGImageDestinationLossyCompressionQuality as String): quality]
      if let data = context.jpegRepresentation(of: composed, colorSpace: space, options: options), data.count <= 1_000_000 { return data }
    }
    return nil
  }
}
