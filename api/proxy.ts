// Vercel Function: /api/proxy
// Reuses the upstream Cloudflare proxy handler (whitelist, body limit, redirect blocking).
import { handleProxy } from '../functions/api/proxy.js'

export const config = { runtime: 'nodejs', maxDuration: 300 }

export default {
  fetch(request: Request): Promise<Response> {
    return handleProxy({
      request,
      env: { PROXY_ALLOWED_ORIGINS: process.env.PROXY_ALLOWED_ORIGINS },
    })
  },
}
