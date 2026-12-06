
const express = require("express");
const cors = require("cors");
const crypto = require("crypto");

const app = express();

app.use(cors());
app.use(express.json());

// Temporary OTP storage (testing only)
const otpStore = new Map();

app.get("/", (req, res) => {
  res.send("Farm2Home Backend is Running!");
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

// Generate OTP (testing only)
app.post("/api/send-otp", (req, res) => {
  const { phone } = req.body;

  if (!/^[6-9]\d{9}$/.test(phone || "")) {
    return res.status(400).json({
      message: "Enter a valid 10-digit Indian mobile number"
    });
  }

  const otp = crypto.randomInt(100000, 1000000).toString();

  otpStore.set(phone, {
    otp,
    expiresAt: Date.now() + 5 * 60 * 1000
  });

  // Testing only: OTP appears in backend terminal
  console.log(`Test OTP for ${phone}: ${otp}`);

  res.json({
    message: "Test OTP generated. Check backend terminal."
  });
});

// Verify OTP
app.post("/api/verify-otp", (req, res) => {
  const { phone, otp } = req.body;
  const saved = otpStore.get(phone);

  if (!saved || Date.now() > saved.expiresAt) {
    otpStore.delete(phone);
    return res.status(400).json({
      message: "OTP expired or not found"
    });
  }

  if (saved.otp !== otp) {
    return res.status(400).json({
      message: "Incorrect OTP"
    });
  }

  otpStore.delete(phone);

  res.json({
    success: true,
    message: "Login successful!"
  });
});

app.listen(5000, () => {
  console.log("Farm2Home server running on port 5000");
});
