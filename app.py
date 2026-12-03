from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "Hello from Kabale University!"


if __name__ == "__main__":
    # Listen on all container interfaces so Docker and Kubernetes can reach the app.
    app.run(host="0.0.0.0", port=8080)