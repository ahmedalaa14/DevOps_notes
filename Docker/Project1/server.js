const http = require("node:http");
const { MongoClient } = require("mongodb");

const port = Number(process.env.PORT) || 3000;
const mongoUri = process.env.MONGODB_URI || "mongodb://localhost:27017";
const mongoUsername = process.env.MONGODB_USERNAME;
const mongoPassword = process.env.MONGODB_PASSWORD;

if (Boolean(mongoUsername) !== Boolean(mongoPassword)) {
  throw new Error("MONGODB_USERNAME and MONGODB_PASSWORD must be provided together");
}

const mongoClient = new MongoClient(mongoUri, mongoUsername
  ? {
      auth: { username: mongoUsername, password: mongoPassword },
      authSource: process.env.MONGODB_AUTH_SOURCE || "admin",
    }
  : {});
const database = mongoClient.db(process.env.MONGODB_DB || "project1");

const server = http.createServer((request, response) => {
  if (request.url === "/health") {
    database.command({ ping: 1 }).then(() => {
      response.writeHead(200, { "Content-Type": "application/json" });
      response.end(JSON.stringify({ status: "ok", database: "connected" }));
    }).catch((error) => {
      console.error("MongoDB health check failed:", error);
      response.writeHead(503, { "Content-Type": "application/json" });
      response.end(JSON.stringify({ status: "error", database: "disconnected" }));
    });
    return;
  }

  response.writeHead(200, { "Content-Type": "text/plain; charset=utf-8" });
  response.end("Hello from Ahmed!\n");
});

mongoClient.connect().then(() => {
  server.listen(port, "0.0.0.0", () => {
    console.log(`Server listening on port ${port}`);
  });
}).catch(async (error) => {
  console.error("Failed to connect to MongoDB:", error);
  try {
    await mongoClient.close();
  } catch (closeError) {
    console.error("Failed to close MongoDB client:", closeError);
  }
  process.exitCode = 1;
});
