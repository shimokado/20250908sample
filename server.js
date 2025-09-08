const http = require('http');
const fs = require('fs');
const path = require('path');
const port = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
    // ルートパスへのリクエスト
    if (req.method === 'GET' && req.url === '/') {
        res.statusCode = 200;
        res.setHeader('Content-Type', 'text/plain; charset=utf-8');
        res.end('Hello!World!!');
    } else if (req.method === 'GET' && req.url === '/data') {
        const dataPath = path.join(__dirname, 'data.txt');
        fs.readFile(dataPath, 'utf8', (err, content) => {
            if (err) {
                console.error('Failed to read data.txt', err);
                res.statusCode = 500;
                res.setHeader('Content-Type', 'text/plain; charset=utf-8');
                return res.end('Server error: could not read data');
            }

            res.statusCode = 200;
            res.setHeader('Content-Type', 'text/html; charset=utf-8');
            res.end(`<!doctype html><h1>Contents of data.txt</h1><pre>${escapeHtml(content)}</pre>`);
        });
    } else {
        res.statusCode = 404;
        res.setHeader('Content-Type', 'text/plain; charset=utf-8');
        res.end('Not Found');
    }
});

function escapeHtml(unsafe) {
    return String(unsafe)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;');
}

server.listen(port, () => console.log(`Listening on port ${port}`));
