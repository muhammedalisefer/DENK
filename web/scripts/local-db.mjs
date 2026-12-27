// Yerel D1 tablolarını drizzle/ klasöründeki geçişlerle kurar. Yalnızca bu bilgisayardaki
// .wrangler/state klasörüne yazar. Uygulanmış geçişler atlanır, kayıtlar korunur.
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { configureToolEnvironment } from "./tool-environment.mjs";

const root = fileURLToPath(new URL("..", import.meta.url));
configureToolEnvironment(root);
const { status, error } = spawnSync(process.execPath, [
  "node_modules/wrangler/bin/wrangler.js", "d1", "migrations", "apply", "site-creator-d1",
  "--local", "--persist-to", ".wrangler/state", "--config", "wrangler.local.json",
], { cwd: root, stdio: "inherit", env: { ...process.env, CI: "1" } });
if (error) throw error;
process.exitCode = status ?? 1;
