import { AuthError } from './auth.js';

export function localToday(now = new Date()) {
  const parts = new Intl.DateTimeFormat('en-CA', { timeZone: 'Europe/Istanbul', year:'numeric', month:'2-digit', day:'2-digit' }).formatToParts(now);
  const get = type => parts.find(p => p.type === type).value;
  return `${get('year')}-${get('month')}-${get('day')}`;
}
function dateValue(value) {
  if (value == null) return null;
  if (typeof value !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value) || value < '1900-01-01') throw new AuthError(400,'Kullanım tarihi geçersiz.');
  const parsed = new Date(`${value}T00:00:00Z`);
  if (!Number.isFinite(parsed.getTime()) || parsed.toISOString().slice(0,10) !== value) throw new AuthError(400,'Kullanım tarihi geçersiz.');
  return value;
}
export function usagePeriod(body, today = localToday()) {
  const provided = ['usedFrom','usedUntil','isOngoing'].some(k => Object.hasOwn(body,k));
  if (!provided) {
    if (body.shareUsage === true) throw new AuthError(400,'Kullanım süresini paylaşmak için tarih gir.');
    return null; // Older clients preserve private dates on update.
  }
  const from = dateValue(body.usedFrom), until = dateValue(body.usedUntil);
  if (typeof body.isOngoing !== 'boolean') throw new AuthError(400,'Kullanıma devam edip etmediğini belirt.');
  if ((!from && (until || body.isOngoing)) || (from && !body.isOngoing && !until) || (until && until < from) || (body.isOngoing && until)) throw new AuthError(400,'Başlangıç, bitiş ve devam etme bilgilerini kontrol et.');
  if ((from && from > today) || (until && until > today)) throw new AuthError(400,'Kullanım tarihi gelecekte olamaz.');
  return { from, until, ongoing: from ? body.isOngoing : null,
    days: from ? Math.round((Date.parse(`${until ?? today}T00:00:00Z`)-Date.parse(`${from}T00:00:00Z`))/86400000)+1 : null };
}
