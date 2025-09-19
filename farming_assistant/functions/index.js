const functions = require("firebase-functions");
const { GoogleGenerativeAI } = require("@google/generative-ai");

// Load API key from Firebase config
const genAI = new GoogleGenerativeAI(functions.config().genai.key);

// Cloud Function: Chatbot
exports.chatWithAI = functions.https.onRequest(async (req, res) => {
  try {
    const userMessage = req.body.message;

    if (!userMessage) {
      return res.status(400).send({ error: "Message is required" });
    }

    const model = genAI.getGenerativeModel({ model: "gemini-pro" });

    const result = await model.generateContent(userMessage);
    const aiResponse = result.response.text();

    res.status(200).send({ reply: aiResponse });
  } catch (error) {
    console.error("Error in chatWithAI:", error);
    res.status(500).send({ error: error.message });
  }
});
