
const express = require("express");
const cors = require("cors");
const crypto = require("crypto");

const app = express();

app.use(cors());
app.use(express.json());

// Temporary OTP storage for testing
const otpStore = new Map();

// Home
app.get("/", (req, res) => {
  res.send("Farm2Home Backend is Running!");
});

// Health check
app.get("/health", (req, res) => {
  res.json({
    success: true,
    message: "Backend Working"
  });
});

// Products
app.get("/api/products", (req, res) => {
  res.json([
    { name: "Rice", price: 60 },
    { name: "Wheat", price: 45 },
    { name: "Sugar", price: 50 },
    { name: "Toor Dal", price: 120 },
    { name: "Oil", price: 140 },
    { name: "Tomatoes", price: 40 },
    { name: "Potatoes", price: 35 },
    { name: "Onions", price: 45 }
  ]);
});

// Send OTP
app.post("/api/send-otp", (req, res) => {
  try {
    const phone = String(req.body.phone || "").trim();

    if (!/^[6-9]\d{9}$/.test(phone)) {
      return res.status(400).json({
        success: false,
        message: "Invalid phone number"
      });
    }

    const otp = crypto.randomInt(100000, 1000000).toString();

    otpStore.set(phone, {
      otp,
      expiresAt: Date.now() + 5 * 60 * 1000
    });

    console.log("TEST OTP:", otp);

    res.status(200).json({
      success: true,
      message: "OTP generated successfully"
    });

  } catch (error) {
    console.error("SEND OTP ERROR:", error);

    res.status(500).json({
      success: false,
      message: "OTP generation failed"
    });
  }
});

// Verify OTP
app.post("/api/verify-otp", (req, res) => {
  try {
    const phone = String(req.body.phone || "").trim();
    const otp = String(req.body.otp || "").trim();

    const saved = otpStore.get(phone);

    if (!saved || Date.now() > saved.expiresAt) {
      otpStore.delete(phone);

      return res.status(400).json({
        success: false,
        message: "OTP expired. Request a new OTP."
      });
    }

    if (saved.otp !== otp) {
      return res.status(400).json({
        success: false,
        message: "Incorrect OTP"
      });
    }

    otpStore.delete(phone);

    res.status(200).json({
      success: true,
      message: "Login successful"
    });

  } catch (error) {
    console.error("VERIFY OTP ERROR:", error);

    res.status(500).json({
      success: false,
      message: "Verification failed"
    });
  }
});

// Server
const PORT = process.env.PORT || 5000;

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Farm2Home running on port ${PORT}`);
});
