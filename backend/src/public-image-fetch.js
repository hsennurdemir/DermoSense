import https from 'node:https';
import { lookup } from 'node:dns/promises';

export function publicIpv4(value) {
  if (!/^\d+\.\d+\.\d+\.\d+$/.test(value)) return false;
  const parts = value.split('.').map(Number);
  if (parts.some(n => n > 255)) return false;
  const [a,b] = parts;
  return !(a === 0 || a === 10 || a === 127 || a >= 224 ||
    (a === 169 && b === 254) || (a === 172 && b >= 16 && b <= 31) ||
    (a === 192 && [0,168].includes(b)) || (a === 100 && b >= 64 && b <= 127) ||
    (a === 198 && [18,19,51].includes(b)) || (a === 203 && b === 0));
}

// Strict host allowlist + DNS pinning on every redirect avoids SSRF and DNS rebinding.
export function createPublicImageFetcher({ resolve = lookup, request = https.request } = {}) {
  return async function get(url, allowedHosts, limit = 1024 * 1024, hops = 0, timeoutMs = 4000) {
    const target = new URL(url);
    if (target.protocol !== 'https:' || target.username || target.password || target.port || !allowedHosts.has(target.hostname) || hops > 3) throw new Error('IMAGE_URL_REJECTED');
    const addresses = await resolve(target.hostname, { all: true, family: 4 });
    if (!addresses.length || addresses.some(a => !publicIpv4(a.address))) throw new Error('IMAGE_ADDRESS_REJECTED');
    const address = addresses[0].address;
    return new Promise((resolveResult, reject) => {
      const req = request(target, {
        method: 'GET', headers: { 'User-Agent': 'DermoSense/0.1', 'Accept-Encoding': 'identity' },
        lookup: (_hostname, options, done) => options?.all ? done(null, [{ address, family: 4 }]) : done(null, address, 4),
      }, response => {
        if ([301,302,303,307,308].includes(response.statusCode)) {
          response.resume();
          if (!response.headers.location) return reject(new Error('IMAGE_REDIRECT_INVALID'));
          get(new URL(response.headers.location, target).href, allowedHosts, limit, hops + 1, timeoutMs).then(resolveResult, reject);
          return;
        }
        if (response.statusCode !== 200 || Number(response.headers['content-length'] || 0) > limit ||
            (response.headers['content-encoding'] && response.headers['content-encoding'] !== 'identity')) {
          response.destroy(); reject(new Error('IMAGE_FETCH_REJECTED')); return;
        }
        const chunks = []; let bytes = 0;
        response.on('data', chunk => {
          bytes += chunk.length;
          if (bytes > limit) { response.destroy(); reject(new Error('IMAGE_TOO_LARGE')); }
          else chunks.push(chunk);
        });
        response.on('end', () => resolveResult({ bytes: Buffer.concat(chunks), contentType: String(response.headers['content-type'] || '').split(';')[0], url: target.href }));
        response.on('error', reject);
      });
      req.on('error', reject);
      const timer = setTimeout(() => req.destroy(new Error('IMAGE_TIMEOUT')), timeoutMs);
      req.on('close', () => clearTimeout(timer));
      req.end();
    });
  };
}
export function imageMime(bytes) {
  if (bytes.length < 12) return null;
  if (bytes[0] === 255 && bytes[1] === 216 && bytes[2] === 255) return 'image/jpeg';
  if (bytes.subarray(0,8).equals(Buffer.from([137,80,78,71,13,10,26,10]))) return 'image/png';
  if (bytes.toString('ascii',0,4) === 'RIFF' && bytes.toString('ascii',8,12) === 'WEBP') return 'image/webp';
  return null;
}
