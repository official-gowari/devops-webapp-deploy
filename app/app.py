import os
from flask import Flask, jsonify
from dotenv import load_dotenv

load_dotenv("/opt/devops-webapp/config/.env")

app = Flask(__name__)

@app.route("/")
def index():
    return jsonify({
        "app": os.getenv("APP_NAME", "WebApp"),
        "environment": os.getenv("APP_ENV", "development"),
        "status": "running"
    })

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

if __name__ == "__main__":
    port = int(os.getenv("APP_PORT", 5000))
    app.run(host="127.0.0.1", port=port)
