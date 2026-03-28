from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

@app.route("/submittodoitem", methods=["POST"])
def submit():
    data = request.json
    item_name = data.get("itemName")
    item_desc = data.get("itemDescription")

    print("Received:", item_name, item_desc)

    return jsonify({"message": "Data received"}), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)