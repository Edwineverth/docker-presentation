import os from "node:os";
import express from "express";
import { message } from "./util";

// Servicio TypeScript para demostrar targets de Docker:
// - `--target typecheck` para validar rápido en CI
// - `--target build` para compilar TS
// - imagen final runtime con deps de producción + output compilado
const app = express();
app.use(express.json());

// Endpoint raíz: devuelve metadatos para validar wiring del contenedor.
app.get("/", (req, res) => {
  res.json({
    message: message(),
    method: req.method,
    path: req.path,
    hostname: os.hostname(),
    timestamp: new Date().toISOString(),
  });
});

// Endpoint de salud para smoke tests.
app.get("/healthz", (_req, res) => {
  res.status(200).send("ok");
});

// Bind en 0.0.0.0 para networking del contenedor.
const port = process.env.PORT ? Number(process.env.PORT) : 8080;
app.listen(port, "0.0.0.0", () => {
  console.log(`listening on :${port}`);
});
