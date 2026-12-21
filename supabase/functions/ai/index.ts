// Server AI dùng chung: giữ GEMINI_API_KEY bí mật trên Supabase, web gọi qua đây
const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};
Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  try {
    const { messages, json } = await req.json();
    const key = Deno.env.get("GEMINI_API_KEY");
    const model = Deno.env.get("GEMINI_MODEL") || "gemini-3.5-flash-lite";
    const r = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent?key=${key}`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          contents: messages.slice(-20).map((m: any) => ({
            role: m.role === "assistant" ? "model" : "user",
            parts: [{ text: String(m.content).slice(0, 8000) }],
          })),
          generationConfig: json ? { responseMimeType: "application/json" } : {},
        }),
      },
    );
    const d = await r.json();
    if (d.error) throw new Error(d.error.message);
    const text = d.candidates[0].content.parts.map((p: any) => p.text).join("");
    return new Response(JSON.stringify({ text }), { headers: { ...cors, "Content-Type": "application/json" } });
  } catch (e) {
    return new Response(JSON.stringify({ error: String(e) }), { status: 500, headers: { ...cors, "Content-Type": "application/json" } });
  }
});
