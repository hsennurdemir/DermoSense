import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

export const imageDirectory = fileURLToPath(new URL('../.local/product-images/', import.meta.url));
export const imageManifest = fileURLToPath(new URL('../catalogue/product_images.json', import.meta.url));

export function getProductImage(key) {
  if (typeof key !== 'string' || !/^[a-z0-9-]{1,64}$/.test(key)) return null;
  try {
    const record = JSON.parse(fs.readFileSync(imageManifest, 'utf8')).images?.[key];
    if (!record || !/^[a-z0-9-]+\.(jpg|png|webp|avif)$/.test(record.fileName)) return null;
    const filePath = path.join(imageDirectory, record.fileName);
    if (!fs.statSync(filePath).isFile()) return null;
    return { filePath, url: `/product-images/${key}` };
  } catch {
    return null;
  }
}
