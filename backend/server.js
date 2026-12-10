
const express = require("express");
const cors = require("cors");
const crypto = require("crypto");

const app = express();

// Middleware
app.use(cors({
  origin: "*",
  methods: ["GET", "POST", "OPTIONS"],
  allowedHeaders: ["Content-Type"]
}));

app.use(express.json());

// Temporary OTP storage (testing only)
const otpStore = new Map();

// Home API
app.get("/", (req, res) => {
  res.send("Farm2Home Backend is Running!");
});

// Health Check API
app.get("/health", (req, res) => {
  res.json({
    success: true,
    message: "Farm2Home Backend is Working!"
  });
});

// Products API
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

// GET information only (does not send OTP)
app.get("/api/send-otp", (req, res) => {
  res.json({
    success: false,
    message: "Please use POST request to send OTP."
  });
});

// Send OTP API
app.post("/api/send-otp", (req, res) => {
  try {
    const phone = String(req.body.phone || "").trim();

    if (!/^[6-9]\d{9}$/.test(phone)) {
      return res.status(400).json({
        success: false,
        message: "Enter a valid 10-digit Indian mobile number"
      });
    }

    const otp = crypto.randomInt(100000, 1000000).toString();

    otpStore.set(phone, {
      otp: otp,
      expiresAt: Date.now() + 5 * 60 * 1000
    });

    // Testing only: OTP appears in Render backend logs
    console.log(`Test OTP generated for ${phone}: ${otp}`);

    return res.json({
      success: true,
      message: "Test OTP generated. Check backend logs."
    });

  } catch (error) {
    console.error("Send OTP Error:", error);

    return res.status(500).json({
      success: false,
      message: "Unable to send OTP. Please try again."
    });
  }
});

// Verify OTP API
app.post("/api/verify-otp", (req, res) => {
  try {
    const phone = String(req.body.phone || "").trim();
    const otp = String(req.body.otp || "").trim();

    if (!phone || !otp) {
      return res.status(400).json({
        success: false,
        message: "Phone number and OTP are required"
      });
    }

    const saved = otpStore.get(phone);

    if (!saved || Date.now() > saved.expiresAt) {
      otpStore.delete(phone);

      return res.status(400).json({
        success: false,
        message: "OTP expired or not found. Please request a new OTP."
      });
    }

    if (saved.otp !== otp) {
      return res.status(400).json({
        success: false,
        message: "Incorrect OTP"
      });
    }

    otpStore.delete(phone);

    return res.json({
      success: true,
      message: "Login successful!"
    });

  } catch (error) {
    console.error("Verify OTP Error:", error);

    return res.status(500).json({
      success: false,
      message: "OTP verification failed. Please try again."
    });
  }
});

// Invalid API route handler
app.use((req, res) => {
  res.status(404).json({
    success: false,
    message: "API route not found"
  });
});

// Server
const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
  console.log(`Farm2Home Backend running on port ${PORT}`);
});

