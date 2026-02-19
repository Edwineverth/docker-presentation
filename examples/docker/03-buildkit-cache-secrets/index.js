const fs = require("node:fs");

// Este script se ejecuta en runtime (cuando haces `docker run`).
// El objetivo es demostrar que el secreto usado en build NO quedó dentro de la imagen.
//
// Si el secreto se hubiera "horneado" en la imagen, podrías leerlo acá, lo cual es un riesgo.
// Con BuildKit secrets (mount efímero), el archivo solo existe durante el RUN del build.
function main() {
  const buildProof = process.env.BUILD_PROOF ?? "not-set";
  const secretPath = "/run/secrets/token";

  console.log("hello from buildkit demo (Node.js)");
  console.log(`BUILD_PROOF=${buildProof}`);
  console.log(`secret file exists at runtime? ${fs.existsSync(secretPath)}`);
}

main();

