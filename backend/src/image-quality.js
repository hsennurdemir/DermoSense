// Inspect actual raster headers; search-result dimensions and byte count are not reliable.
export function imageDimensions(b) {
 try {
  if (b.length >= 24 && b.subarray(0,8).equals(Buffer.from([137,80,78,71,13,10,26,10])) && b.toString('ascii',12,16)==='IHDR') return {width:b.readUInt32BE(16),height:b.readUInt32BE(20)};
  if (b.length >= 12 && b[0]===255 && b[1]===216) {
   let p=2;
   while (p+4<=b.length) {
    if(b[p++]!==255)return null;
    while(b[p]===255)p++;
    const marker=b[p++];
    if(marker===0xd9||marker===0xda)return null;
    if(marker===1||(marker>=0xd0&&marker<=0xd7))continue;
    const n=b.readUInt16BE(p);
    if(n<2||p+n>b.length)return null;
    if([0xc0,0xc1,0xc2,0xc3,0xc5,0xc6,0xc7,0xc9,0xca,0xcb,0xcd,0xce,0xcf].includes(marker))return n>=7?{width:b.readUInt16BE(p+5),height:b.readUInt16BE(p+3)}:null;
    p+=n;
   }
  }
  if(b.length>=30&&b.toString('ascii',0,4)==='RIFF'&&b.toString('ascii',8,12)==='WEBP'){
   const type=b.toString('ascii',12,16);
   if(type==='VP8X')return {width:1+b.readUIntLE(24,3),height:1+b.readUIntLE(27,3)};
   if(type==='VP8 '&&b[23]===0x9d&&b[24]===1&&b[25]===0x2a)return {width:b.readUInt16LE(26)&0x3fff,height:b.readUInt16LE(28)&0x3fff};
   if(type==='VP8L'&&b[20]===0x2f){const n=b.readUInt32LE(21);return {width:1+(n&0x3fff),height:1+((n>>>14)&0x3fff)};}
  }
 }catch{}
 return null;
}
export function clearProductImage(bytes) {
 const d=imageDimensions(bytes);
 return !!d && Math.min(d.width,d.height)>=320 && Math.max(d.width,d.height)>=640 && Math.max(d.width,d.height)<=12000;
}
