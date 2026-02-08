import cors from 'cors';
import dotenv from 'dotenv';
import express from 'express';
import http from 'http';
import { WebSocketServer } from 'ws';

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json());

const products = [
  { id: 'p1', name: 'Sample Product', price: 199, active: true },
];

app.get('/health', (_req, res) => {
  res.json({ ok: true });
});

app.get('/api/products', (_req, res) => {
  res.json(products);
});

app.post('/api/orders', (req, res) => {
  const order = { id: 'o1', status: 'created', ...req.body };
  res.status(201).json(order);
  broadcast({ type: 'order.created', payload: order });
});

const server = http.createServer(app);
const wss = new WebSocketServer({ server });

function broadcast(message: unknown) {
  const data = JSON.stringify(message);
  for (const client of wss.clients) {
    if (client.readyState === 1) {
      client.send(data);
    }
  }
}

const port = process.env.PORT ? Number(process.env.PORT) : 4000;
server.listen(port, () => {
  console.log(`API listening on ${port}`);
});
