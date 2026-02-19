// Ejemplo educativo de handler para Lambda en formato ZIP.
// Este handler funciona en AWS y también en LocalStack (sin necesidad de ECR).

exports.handler = async (event, context) => {
  const who = event && typeof event === "object" ? event.who : undefined;

  return {
    statusCode: 200,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      message: "hola desde Lambda (Node ZIP en LocalStack)",
      who: who ?? "unknown",
      functionName: context?.functionName,
      awsRegion: process.env.AWS_REGION,
      timestamp: Date.now(),
    }),
  };
};

