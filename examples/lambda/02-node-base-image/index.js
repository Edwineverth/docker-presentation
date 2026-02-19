exports.handler = async (event, context) => {
  // La firma del handler es (event, context).
  // `event` es el payload de invocación. `context` contiene metadata del runtime.
  const who = event && typeof event === "object" ? event.who : undefined;

  // Retornar {statusCode, headers, body} sigue la forma común de respuesta tipo "proxy".
  return {
    statusCode: 200,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      message: "hola desde Lambda (node base image)",
      who: who ?? "unknown",
      functionName: context?.functionName,
      awsRegion: process.env.AWS_REGION,
      timestamp: Date.now(),
    }),
  };
};
