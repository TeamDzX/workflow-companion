// 2.10: an unsigned lock is one just made, not a dead one. Before, a process
// that looked in between took it away, and two used the same one-time token.
const fs = require("fs"), path = require("path");
const lock = path.join(process.env.HOME, ".workflow-companion", "token.lock");
fs.writeFileSync(lock, "");
const child = require("child_process").spawn(process.execPath, ["drive.js", '[["workflow_list_tasks"]]'], { stdio: "ignore" });
setTimeout(() => {
  const kept = fs.existsSync(lock) && fs.readFileSync(lock, "utf8") === "";
  try { fs.unlinkSync(lock); } catch (_) {}
  child.on("exit", () => process.exit(kept ? 0 : 1));
}, 1500);
