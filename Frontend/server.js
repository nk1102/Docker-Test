const express = require("express");
const path = require("path");
const bodyParser = require("body-parser");
const axios = require("axios");

const app = express();

app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.json());

// Serve HTML file directly
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "form.html"));
});

// Handle form submission
app.post("/submit", async (req, res) => {
  const { itemName, itemDescription } = req.body;

  try {
    await axios.post("http://localhost:5000/submittodoitem", {
      itemName,
      itemDescription,
    });

    res.send("Data sent to Flask backend!");
  } catch (err) {
    console.error(err.message);
    res.send("Error sending data");
  }
});

app.listen(3000, () => {
  console.log("Frontend running on port 3000");
});