import { Plugin } from "@opencode/plugin"
import { execFile } from "node:child_process"

const SOUND = "/usr/share/sounds/gnome/default/alerts/sonar.ogg"
const DEBOUNCE_MS = 5000

export default Plugin.define({
  id: "alarm",
  async setup(ctx) {
    let lastTriggered = 0
    const controller = new AbortController()

    const trigger = () => {
      const now = Date.now()
      if (now - lastTriggered < DEBOUNCE_MS) return
      lastTriggered = now

      const title = "OpenCode"
      const body = "Proceso finalizado"

      try {
        const n = execFile("notify-send", [title, body], { detached: true, stdio: "ignore" })
        n.unref()
      } catch {
        // ignore
      }

      try {
        const p = execFile("paplay", [SOUND], { detached: true, stdio: "ignore" })
        p.unref()
      } catch {
        // ignore
      }
    }

    void (async () => {
      try {
        for await (const event of ctx.event.subscribe({
          types: ["session.idle", "session.shutdown"],
          signal: controller.signal,
        })) {
          trigger()
        }
      } catch (error) {
        console.error("[alarm] event stream ended:", error)
      }
    })()

    return () => controller.abort()
  },
})
