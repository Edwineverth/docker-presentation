const os = require("os");
const express = require("express");

// Servicio HTTP mínimo para demostrar:
// - builds multi-stage (etapa de dependencias vs etapa runtime)
// - exposición de puertos y checks de salud básicos
const app = express();
app.use(express.json());

// Endpoint raíz: devuelve metadatos para ver la identidad/estado del contenedor.
app.get("/", (req, res) => {
  res.json({
    message: "hola desde Node.js en Docker (multi-stage)",
    method: req.method,
    path: req.path,
    hostname: os.hostname(),
    timestamp: new Date().toISOString(),
  });
});

// Endpoint de salud: útil para smoke tests y probes (curl, k8s, balanceadores).
app.get("/healthz", (req, res) => {
  res.status(200).send("ok");
});

// Bind en 0.0.0.0 para que el servicio sea accesible desde fuera del contenedor.
const port = process.env.PORT ? Number(process.env.PORT) : 8080;
app.listen(port, "0.0.0.0", () => {
  console.log(`listening on :${port}`);
});
