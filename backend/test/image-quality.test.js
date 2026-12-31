import test from 'node:test';
import assert from 'node:assert/strict';
import {imageDimensions,clearProductImage} from '../src/image-quality.js';
const png=(w,h)=>{const b=Buffer.alloc(24);Buffer.from([137,80,78,71,13,10,26,10]).copy(b);b.write('IHDR',12);b.writeUInt32BE(w,16);b.writeUInt32BE(h,20);return b;};
test('actual image dimensions reject tiny search previews regardless of claimed quality',()=>{
 assert.deepEqual(imageDimensions(png(683,785)),{width:683,height:785});
 assert.equal(clearProductImage(png(683,785)),true);
 for(const b of [png(368,250),png(100,1600),png(15000,15000),Buffer.from('<html>image</html>'),Buffer.from([255,216,255])])assert.equal(clearProductImage(b),false);
 const jpg=Buffer.from([255,216,255,192,0,11,8,3,232,3,32,1,1,17,0,255,217]);
 assert.deepEqual(imageDimensions(jpg),{width:800,height:1000});assert.equal(clearProductImage(jpg),true);
 const webp=Buffer.alloc(30);webp.write('RIFF');webp.write('WEBPVP8X',8);webp.writeUIntLE(799,24,3);webp.writeUIntLE(999,27,3);
 assert.deepEqual(imageDimensions(webp),{width:800,height:1000});
});
