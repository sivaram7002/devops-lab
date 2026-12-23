from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return jsonify({"status": "ok", "message": "Notes API is running"})

@app.route("/notes")
def get_notes():
    return jsonify([{"id": 1, "title": "First note"}])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
