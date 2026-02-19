exports.handler = async (event, context) => {
  // Este handler es ejecutado por el Runtime Interface Client (RIC).
  // En local, las requests entran por el Runtime Interface Emulator (RIE),
  // y RIE se las pasa al RIC, que finalmente llama a este handler.
  const who = event && typeof event === "object" ? event.who : undefined;

  return {
    statusCode: 200,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      message: "hola desde Lambda (node slim + aws-lambda-ric)",
      who: who ?? "unknown",
      functionName: context?.functionName,
      awsRegion: process.env.AWS_REGION,
      timestamp: Date.now(),
    }),
  };
};
