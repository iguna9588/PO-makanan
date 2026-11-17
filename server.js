/**
 * PO-Makanan - Lightweight Local Web Server
 * Server HTTP mandiri tanpa dependensi external (menggunakan built-in Node.js).
 * Digunakan untuk menyajikan index.html, admin.html, dan aset toko ke Cloudflare Tunnel.
 */

const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = parseInt(process.env.PORT, 10) || parseInt(process.argv[2], 10) || 8080;
const BASE_DIR = __dirname;

const MIME_TYPES = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.gif': 'image/gif',
  '.svg': 'image/svg+xml',
  '.ico': 'image/x-icon',
  '.webp': 'image/webp',
  '.txt': 'text/plain; charset=utf-8'
};

const server = http.createServer((req, res) => {
  try {
    const parsedUrl = new URL(req.url, `http://${req.headers.host || 'localhost'}`);
    let safePath = path.normalize(decodeURIComponent(parsedUrl.pathname)).replace(/^(\.\.[\/\\])+/, '');
    
    if (safePath === '/' || safePath === '\\') {
      safePath = '/index.html';
    }

    let filePath = path.join(BASE_DIR, safePath);

    fs.stat(filePath, (err, stats) => {
      if (err) {
        res.writeHead(404, { 'Content-Type': 'text/html; charset=utf-8' });
        res.end(`
          <!DOCTYPE html>
          <html>
            <head><meta charset="utf-8"><title>404 Not Found</title></head>
            <body style="font-family:sans-serif; text-align:center; padding:50px; background:#f8fafc; color:#1e293b;">
              <h1 style="color:#ef4444;">404 - Halaman Tidak Ditemukan</h1>
              <p>File atau rute <code>${safePath}</code> tidak ada di server PO-Makanan.</p>
              <p><a href="/" style="display:inline-block; padding:10px 20px; background:#16a34a; color:#fff; text-decoration:none; border-radius:8px; font-weight:bold;">Kembali ke Halaman Toko</a></p>
            </body>
          </html>
        `);
        return;
      }

      if (stats.isDirectory()) {
        filePath = path.join(filePath, 'index.html');
      }

      const ext = path.extname(filePath).toLowerCase();
      const contentType = MIME_TYPES[ext] || 'application/octet-stream';

      fs.readFile(filePath, (readErr, content) => {
        if (readErr) {
          res.writeHead(500, { 'Content-Type': 'text/plain; charset=utf-8' });
          res.end('500 - Gagal membaca file.');
          return;
        }

        res.writeHead(200, {
          'Content-Type': contentType,
          'Access-Control-Allow-Origin': '*',
          'Cache-Control': 'no-cache, no-store, must-revalidate'
        });
        res.end(content);
      });
    });
  } catch (error) {
    res.writeHead(500, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('500 - Internal Server Error: ' + error.message);
  }
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`=======================================================`);
  console.log(`  🥗 PO-ASINAN LOCAL HTTP SERVER AKTIF`);
  console.log(`  - URL Lokal : http://localhost:${PORT}`);
  console.log(`  - Katalog   : http://localhost:${PORT}/index.html`);
  console.log(`  - Admin     : http://localhost:${PORT}/admin.html`);
  console.log(`=======================================================`);
});
