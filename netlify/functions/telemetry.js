exports.handler = async (event) => {
  const headers = {
    "Content-Type": "application/json",
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Headers": "Content-Type, Authorization, X-SVPE-Key",
    "Access-Control-Allow-Methods": "GET, POST, OPTIONS"
  };

  if (event.httpMethod === "OPTIONS") {
    return { statusCode: 204, headers, body: "" };
  }

  if (event.httpMethod === "GET") {
    return {
      statusCode: 200,
      headers,
      body: JSON.stringify({
        ok: true,
        service: "SVPE Telemetry API",
        status: "online",
        time: new Date().toISOString()
      })
    };
  }

  if (event.httpMethod === "POST") {
    let payload = null;
    try { payload = event.body ? JSON.parse(event.body) : null; } catch { payload = event.body || null; }
    // NOTE: This free endpoint accepts and acknowledges telemetry.
    // For persistent storage, connect a free store (Netlify Blobs / Supabase) later.
    console.log("SVPE telemetry:", JSON.stringify({ ts: new Date().toISOString(), ip: event.headers["x-nf-client-connection-ip"] || event.headers["client-ip"], payload }).slice(0, 4000));
    return {
      statusCode: 200,
      headers,
      body: JSON.stringify({ ok: true, received: true, time: new Date().toISOString() })
    };
  }

  return { statusCode: 405, headers, body: JSON.stringify({ ok: false, error: "Method not allowed" }) };
};
