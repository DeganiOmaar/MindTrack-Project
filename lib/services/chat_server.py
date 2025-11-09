from flask import Flask, request, jsonify
from google import genai

# ⚠️ Mets ici TA vraie clé API Gemini
API_KEY = "AIzaSyD2XhbP44ATiMmWJKqsiU1JxxbXUXwsJXg"

client = genai.Client(api_key=API_KEY)

app = Flask(__name__)

@app.post("/chat")
def chat():
    """Endpoint qui reçoit un message et renvoie la réponse de Gemini."""
    data = request.get_json() or {}
    user_message = data.get("message", "").strip()

    if not user_message:
        return jsonify({"error": "message requis"}), 400

    try:
        response = client.models.generate_content(
            model="gemini-2.0-flash",
            contents=user_message,
        )
        reply_text = response.text or "Désolé, je n'ai pas de réponse."
        return jsonify({"reply": reply_text})
    except Exception as e:
        print("Erreur Gemini:", e)
        return jsonify({"error": "Erreur serveur Gemini"}), 500


if __name__ == "__main__":
    # host=0.0.0.0 pour que l'émulateur Android puisse accéder
    app.run(host="0.0.0.0", port=8000, debug=True)