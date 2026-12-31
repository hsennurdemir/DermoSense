// A transcription parser, not a generative ingredient predictor.
// Missing headings, cropped panels and uncertain text stay visibly incomplete.
export function ingredientsFromLabel(text, { allowUnheaded = false } = {}) {
  if (typeof text !== 'string' || text.length > 20000) return [];
  const heading = /(?:\bingr[eé]dients?\b|\binci\b|içindekiler|icindekiler|içerik\s+listesi|icerik\s+listesi)\s*[:：-]?/iu.exec(text.replace(/İ/g, 'I'));
  if (!heading && !allowUnheaded) return [];
  const block = text.slice(heading ? heading.index + heading[0].length : 0)
    .replace(/^(?:\s*\(\s*INCI\s*\)|\s*[/：:-]\s*(?:ingr[eé]dients?|inhaltsstoffe|inci))*/iu, '')
    .replace(/^\s*[:：/-]\s*/, '')
    .split(/(?:\b(?:directions|warnings?|caution|made in|manufactured|distributed|batch|lot|how to use|for external use|usage)\b|kullanım|kullanim|uyarı|uyari|son kullanma|www\.|https?:)/iu)[0]
    .replace(/\r?\n/g, ' ').trim().replace(/[,;]+\s*$/, '');
  if (!/[,;]/.test(block)) return [];
  const items = block.split(/[,;]/).map(value => value.trim().replace(/\.$/, ''));
  // Headerless recognition is limited to the explicitly selected label photo.
  // Do not turn prose, packaging claims or a single phrase into ingredients.
  if (!heading && (items.length < 3 || items.some(i => /[.!?]\s|[<>]|\b(?:cream for|suitable for|apply|avoid|dermatologically|tested|skin care)\b/i.test(i)))) return [];
  // Never silently truncate or drop text and present the remainder as a complete list.
  if (items.some(i => !i || i.length > 150 || /[\x00-\x1f]/.test(i)) || items.length > 150) return [];
  return [...new Map(items.map(i => [i.toLocaleLowerCase('en-US').replace(/\s+/g, ' '), i])).values()];
}
