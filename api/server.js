// EdAI backend. A starting point: add routes for the app below.
// Secret keys go in Render (edai-api > Environment) and are read with
// process.env.NAME. This repository is public, so never write one here.
import { createServer } from "node:http";

const routes = {
  "GET /": () => ({ service: "edai-api" }),
  // Render calls this to check that the service is running.
  "GET /health": () => ({ ok: true }),
};

const server = createServer(async (req, res) => {
  const path = req.url.split("?")[0];
  const route = `${req.method} ${path}`;
  let status = 200, body;
  try {
    if (Object.hasOwn(routes, route)) body = await routes[route](req);
    else { status = 404; body = { error: "Not found" }; }
  } catch (err) {
    console.error(route, err);
    status = 500;
    body = { error: "Something went wrong" };
  }
  res.writeHead(status, { "Content-Type": "application/json" });
  res.end(JSON.stringify(body));
});

const port = process.env.PORT || 3000;
server.listen(port, "0.0.0.0", () => console.log(`edai-api listening on ${port}`));

// Render sends this before each new deploy: finish open requests, then stop.
process.on("SIGTERM", () => server.close(() => process.exit(0)));
