import { createApp } from './app.js';

const app = createApp();
const port = Number(process.env.PORT || 3000);
// Gerçek telefondan erişim için HOST=0.0.0.0 ayarlanabilir.
const host = process.env.HOST || '127.0.0.1';
const server = app.listen(port, host, () => {
  console.log(`DermoSense API: http://${host}:${port}/health`);
});
server.on('error', (error) => {
  console.error('Sunucu başlatılamadı:', error.message);
  process.exitCode = 1;
});
