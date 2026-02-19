const os = require("os");
const express = require("express");

const app = express();
app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    message: "hola desde Node.js en Docker (multi-stage)",
    method: req.method,
    path: req.path,
    hostname: os.hostname(),
    timestamp: new Date().toISOString(),
  });
});

app.get("/healthz", (req, res) => {
  res.status(200).send("ok");
});

const port = process.env.PORT ? Number(process.env.PORT) : 8080;
app.listen(port, "0.0.0.0", () => {
  console.log(`listening on :${port}`);
});

