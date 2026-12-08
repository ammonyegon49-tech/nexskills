import socket
import secrets
import qrcode
from flask import Flask, request, render_template_string

app = Flask(__name__)

PAIR_TOKEN = secrets.token_urlsafe(16)
paired_devices = set()

def get_local_ip():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
    except Exception:
        ip = "127.0.0.1"
    finally:
        s.close()
    return ip

HTML_PAGE = """
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Kali Pair</title>
    <style>
        body { font-family: sans-serif; background: #121212; color: #e0e0e0; text-align: center; padding: 2rem; }
        .card { background: #1e1e1e; padding: 1.5rem; border-radius: 12px; max-width: 400px; margin: auto; }
        .status { color: #4caf50; font-weight: bold; font-size: 1.2rem; }
        input, button { width: 100%; padding: 12px; margin-top: 10px; border-radius: 8px; border: none; box-sizing: border-box; }
        button { background: #2979ff; color: white; font-weight: bold; cursor: pointer; }
    </style>
</head>
<body>
    <div class="card">
        <p class="status">Connected to Kali Laptop</p>
        <p>Device IP: {{ client_ip }}</p>
        <form method="POST" action="/send?token={{ token }}">
            <input type="text" name="message" placeholder="Send text or command to laptop..." required>
            <button type="submit">Send to Laptop</button>
        </form>
        {% if sent %}<p style="color:#81c784;">Sent to terminal!</p>{% endif %}
    </div>
</body>
</html>
"""

@app.route("/pair")
def pair():
    token = request.args.get("token")
    if token != PAIR_TOKEN:
        return "Invalid or expired pairing token.", 403
    
    client_ip = request.remote_addr
    user_agent = request.headers.get("User-Agent", "Unknown Device")
    
    if client_ip not in paired_devices:
        paired_devices.add(client_ip)
        print(f"\n[+] NEW PHONE PAIRED!")
        print(f"    IP Address : {client_ip}")
        print(f"    Device Info: {user_agent}\n")
        
    return render_template_string(HTML_PAGE, client_ip=client_ip, token=token, sent=False)

@app.route("/send", methods=["POST"])
def receive_data():
    token = request.args.get("token")
    if token != PAIR_TOKEN:
        return "Unauthorized", 403
        
    msg = request.form.get("message", "")
    print(f"[Phone -> Laptop] {msg}")
    return render_template_string(HTML_PAGE, client_ip=request.remote_addr, token=token, sent=True)

if __name__ == "__main__":
    local_ip = "PASTE_YOUR_WINDOWS_WIFI_IP_HERE"
    port = 5000
    pair_url = f"http://{local_ip}:{port}/pair?token={PAIR_TOKEN}"

    print("=" * 50)
    print("Scan this QR code with your phone's camera:")
    print(f"URL: {pair_url}")
    print("=" * 50)

    qr = qrcode.QRCode(border=2)
    qr.add_data(pair_url)
    qr.make(fit=True)
    qr.print_ascii(invert=True)

    app.run(host="0.0.0.0", port=port)
