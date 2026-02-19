exports.handler = async (event, context) => {
  const who = event && typeof event === "object" ? event.who : undefined;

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

