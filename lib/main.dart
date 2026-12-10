
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as material;
import 'package:http/http.dart' as http;

const String apiBaseUrl = 'https://farm2home-6o4f.onrender.com';
const double deliveryCharge = 20;

final ValueNotifier<String> appLanguage = ValueNotifier<String>('en');
final ValueNotifier<int> cartVersion = ValueNotifier<int>(0);
final ValueNotifier<int> orderVersion = ValueNotifier<int>(0);

String userPhone = '';
String userName = '';
String userAddress = '';

int productCounter = 9;
int orderCounter = 1;

void refreshCart() => cartVersion.value++;
void refreshOrders() => orderVersion.value++;

const Map<String, Map<String, String>> translations = {
  'te': {
    'Login': 'లాగిన్',
    'Welcome to Farm2Home': 'Farm2Home కి స్వాగతం',
    'Select your role': 'మీ పాత్రను ఎంచుకోండి',
    'Customer': 'వినియోగదారు',
    'Farmer': 'రైతు',
    'Phone Number': 'ఫోన్ నంబర్',
    'Send OTP': 'OTP పంపండి',
    'Sending...': 'పంపుతోంది...',
    'OTP Verification': 'OTP ధృవీకరణ',
    'Verify Your Number': 'మీ నంబర్‌ను ధృవీకరించండి',
    'Enter OTP': 'OTP నమోదు చేయండి',
    'Verify & Login': 'ధృవీకరించి లాగిన్ అవ్వండి',
    'Verifying...': 'ధృవీకరిస్తోంది...',
    'Resend OTP': 'OTP మళ్లీ పంపండి',
    'Resending...': 'మళ్లీ పంపుతోంది...',
    'Farm2Home 🌱': 'Farm2Home 🌱',
    'Fresh from Farm': 'పొలం నుంచి తాజావి',
    'Categories': 'వర్గాలు',
    'Available Products': 'అందుబాటులో ఉన్న ఉత్పత్తులు',
    'Add to Cart': 'కార్ట్‌లో చేర్చండి',
    'My Cart': 'నా కార్ట్',
    'Your cart is empty': 'మీ కార్ట్ ఖాళీగా ఉంది',
    'Add products to start shopping': 'షాపింగ్ ప్రారంభించడానికి ఉత్పత్తులను చేర్చండి',
    'Payment Method': 'చెల్లింపు విధానం',
    'Cash on Delivery': 'డెలివరీ సమయంలో నగదు',
    'UPI (Demo)': 'UPI (డెమో)',
    'Place Order': 'ఆర్డర్ చేయండి',
    'Order Placed Successfully!': 'ఆర్డర్ విజయవంతంగా నమోదైంది!',
    'Continue Shopping': 'షాపింగ్ కొనసాగించండి',
    'My Orders': 'నా ఆర్డర్లు',
    'You have no orders yet': 'మీకు ఇంకా ఆర్డర్లు లేవు',
    'Cancel Order': 'ఆర్డర్ రద్దు చేయండి',
    'My Profile': 'నా ప్రొఫైల్',
    'Delivery Address': 'డెలివరీ చిరునామా',
    'Address not added': 'చిరునామా జోడించలేదు',
    'Edit Profile': 'ప్రొఫైల్ మార్చండి',
    'Save Profile': 'ప్రొఫైల్ సేవ్ చేయండి',
    'Full Name': 'పూర్తి పేరు',
    'Logout': 'లాగ్ అవుట్',
    'Settings': 'సెట్టింగ్స్',
    'Language': 'భాష',
    'Choose your language': 'మీ భాషను ఎంచుకోండి',
    'Language updated': 'భాష మార్చబడింది',
    'Home': 'హోమ్',
    'Cart': 'కార్ట్',
    'Orders': 'ఆర్డర్లు',
    'Profile': 'ప్రొఫైల్',
    'Farmer Dashboard 🌾': 'రైతు డాష్‌బోర్డ్ 🌾',
    'New Orders': 'కొత్త ఆర్డర్లు',
    'Confirmed': 'ధృవీకరించినవి',
    'Delivery': 'డెలివరీ',
    'Completed': 'పూర్తయినవి',
    'Cancelled': 'రద్దు చేసినవి',
    'Payments': 'చెల్లింపులు',
    'Products & Stock': 'ఉత్పత్తులు & స్టాక్',
    'Add Product': 'ఉత్పత్తి చేర్చండి',
    'Product Name': 'ఉత్పత్తి పేరు',
    'Price': 'ధర',
    'Stock': 'స్టాక్',
    'Category': 'వర్గం',
    'Update Stock': 'స్టాక్ అప్‌డేట్ చేయండి',
    'Delete Product': 'ఉత్పత్తిని తొలగించండి',
    'Add': 'చేర్చండి',
    'Update': 'అప్‌డేట్',
    'Confirm Order': 'ఆర్డర్ నిర్ధారించండి',
    'Send for Delivery': 'డెలివరీకి పంపండి',
    'Mark as Completed': 'పూర్తయినట్లు గుర్తించండి',
    'Payment Dashboard': 'చెల్లింపుల డాష్‌బోర్డ్',
    'Order-wise Payment Details': 'ఆర్డర్ వారీగా చెల్లింపు వివరాలు',
    'No payment records yet': 'ఇంకా చెల్లింపు వివరాలు లేవు',
    'Mark Payment as Received': 'చెల్లింపు అందినట్లు గుర్తించండి',
    'All': 'అన్నీ',
    'Grains': 'ధాన్యాలు',
    'Pulses': 'పప్పులు',
    'Vegetables': 'కూరగాయలు',
    'Fruits': 'పండ్లు',
    'Essentials': 'నిత్యావసరాలు',
    'Rice': 'బియ్యం',
    'Wheat': 'గోధుమలు',
    'Sugar': 'చక్కెర',
    'Toor Dal': 'కందిపప్పు',
    'Oil': 'నూనె',
    'Tomatoes': 'టమోటాలు',
    'Potatoes': 'బంగాళాదుంపలు',
    'Onions': 'ఉల్లిపాయలు',
  },
  'hi': {
    'Login': 'लॉगिन',
    'Customer': 'ग्राहक',
    'Farmer': 'किसान',
    'Phone Number': 'फ़ोन नंबर',
    'Send OTP': 'OTP भेजें',
    'Enter OTP': 'OTP दर्ज करें',
    'Verify & Login': 'सत्यापित करें और लॉगिन करें',
    'Home': 'होम',
    'Cart': 'कार्ट',
    'Orders': 'ऑर्डर',
    'Profile': 'प्रोफ़ाइल',
    'My Cart': 'मेरा कार्ट',
    'My Orders': 'मेरे ऑर्डर',
    'My Profile': 'मेरी प्रोफ़ाइल',
    'Add to Cart': 'कार्ट में जोड़ें',
    'Place Order': 'ऑर्डर करें',
    'Logout': 'लॉगआउट',
    'Settings': 'सेटिंग्स',
    'Language': 'भाषा',
    'Rice': 'चावल',
    'Wheat': 'गेहूँ',
    'Sugar': 'चीनी',
    'Oil': 'तेल',
    'Tomatoes': 'टमाटर',
    'Potatoes': 'आलू',
    'Onions': 'प्याज़',
  },
  'ta': {
    'Login': 'உள்நுழை',
    'Customer': 'வாடிக்கையாளர்',
    'Farmer': 'விவசாயி',
    'Phone Number': 'தொலைபேசி எண்',
    'Send OTP': 'OTP அனுப்பு',
    'Enter OTP': 'OTP உள்ளிடவும்',
    'Verify & Login': 'சரிபார்த்து உள்நுழை',
    'Home': 'முகப்பு',
    'Cart': 'கூடை',
    'Orders': 'ஆர்டர்கள்',
    'Profile': 'சுயவிவரம்',
    'My Cart': 'என் கூடை',
    'My Orders': 'என் ஆர்டர்கள்',
    'My Profile': 'என் சுயவிவரம்',
    'Add to Cart': 'கூடையில் சேர்',
    'Place Order': 'ஆர்டர் செய்',
    'Logout': 'வெளியேறு',
    'Settings': 'அமைப்புகள்',
    'Language': 'மொழி',
    'Rice': 'அரிசி',
    'Wheat': 'கோதுமை',
    'Sugar': 'சர்க்கரை',
    'Oil': 'எண்ணெய்',
    'Tomatoes': 'தக்காளி',
    'Potatoes': 'உருளைக்கிழங்கு',
    'Onions': 'வெங்காயம்',
  },
};

String translateText(String value) {
  if (appLanguage.value == 'en') return value;
  return translations[appLanguage.value]?[value] ?? value;
}

// Text wrapper: translates labels throughout the app.
class Text extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;

  const Text(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return material.Text(
      translateText(data),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }
}

// ================= MODELS =================

class Product {
  String id;
  String name;
  String category;
  String emoji;
  double price;
  int stock;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.emoji,
  });
}

class CartItem {
  Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class OrderLine {
  Product product;
  String productName;
  double price;
  int quantity;

  OrderLine({
    required this.product,
    required this.productName,
    required this.price,
    required this.quantity,
  });

  double get total => price * quantity;
}

class OrderModel {
  String id;
  String customerName;
  String phone;
  String address;
  String status;
  String paymentMethod;
  String paymentStatus;
  List<OrderLine> items;
  DateTime date;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.items,
    required this.date,
  });

  double get itemTotal =>
      items.fold(0, (sum, item) => sum + item.total);

  double get total => itemTotal + deliveryCharge;
}

// ================= GLOBAL DATA =================

final List<Product> products = [
  Product(id: '1', name: 'Rice', category: 'Grains', price: 60, stock: 100, emoji: '🌾'),
  Product(id: '2', name: 'Wheat', category: 'Grains', price: 45, stock: 80, emoji: '🌾'),
  Product(id: '3', name: 'Sugar', category: 'Essentials', price: 50, stock: 50, emoji: '🍚'),
  Product(id: '4', name: 'Toor Dal', category: 'Pulses', price: 120, stock: 40, emoji: '🫘'),
  Product(id: '5', name: 'Oil', category: 'Essentials', price: 140, stock: 30, emoji: '🫙'),
  Product(id: '6', name: 'Tomatoes', category: 'Vegetables', price: 40, stock: 60, emoji: '🍅'),
  Product(id: '7', name: 'Potatoes', category: 'Vegetables', price: 35, stock: 70, emoji: '🥔'),
  Product(id: '8', name: 'Onions', category: 'Vegetables', price: 45, stock: 60, emoji: '🧅'),
];

final List<CartItem> cart = [];
final List<OrderModel> orders = [];

String productPhotoUrl(String name) {
  final n = name.toLowerCase();

  if (n.contains('rice')) {
    return 'https://images.pexels.com/photos/13362296/pexels-photo-13362296.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (n.contains('wheat')) {
    return 'https://cdn.pixabay.com/photo/2021/03/19/07/45/cereal-grains-6106820_1280.jpg';
  }
  if (n.contains('sugar')) {
    return 'https://images.pexels.com/photos/37105582/pexels-photo-37105582.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (n.contains('dal') || n.contains('toor')) {
    return 'https://organicmandya.com/cdn/shop/files/TurDal_2_455a319e-0c1a-4702-8f51-37233dad5b37.jpg?v=1719136478&width=1024';
  }
  if (n.contains('oil')) {
    return 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=900&q=85';
  }
  if (n.contains('tomato')) {
    return 'https://images.pexels.com/photos/4022098/pexels-photo-4022098.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (n.contains('potato')) {
    return 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?auto=format&fit=crop&w=900&q=85';
  }
  if (n.contains('onion')) {
    return 'https://images.unsplash.com/photo-1508747703725-719777637510?auto=format&fit=crop&w=900&q=85';
  }

  return 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=900&q=85';
}

// ================= MAIN APP =================

void main() {
  runApp(const Farm2HomeApp());
}

class Farm2HomeApp extends StatelessWidget {
  const Farm2HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Farm2Home',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF6FAF3),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF6FAF3),
              foregroundColor: Color(0xFF174D2B),
              elevation: 0,
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}

// ================= SPLASH SCREEN =================

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF103D24),
              Color(0xFF237443),
              Color(0xFF77AD55),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const SizedBox(height: 35),
                const Icon(Icons.eco, color: Colors.white, size: 55),
                const Text(
                  'Farm2Home',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Freshness Straight From The Farm',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Healthy food, happy farmers and fresh products delivered to your home.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 25),
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1592982537447-6f2a6a0a5f8f?auto=format&fit=crop&w=1000&q=85',
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 280,
                      color: Colors.green.shade300,
                      child: const Icon(Icons.agriculture, size: 100),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'From Farmers. For Families.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 230,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.login),
                    label: const Text(
                      'LOGIN',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'No Middlemen • Fresh Quality • Fair Prices',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= LOGIN SCREEN =================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneController = TextEditingController();
  String role = 'Customer';
  bool sending = false;

  Future<void> continueLogin() async {
    final phone = phoneController.text.trim();

    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid 10-digit Indian phone number'),
        ),
      );
      return;
    }

    setState(() => sending = true);

    try {
      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/api/send-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'phone': phone}),
          )
          .timeout(const Duration(seconds: 30));

      if (!mounted) return;

      if (response.statusCode == 200) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OtpScreen(phone: phone, role: role),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not generate OTP: ${response.body}'),
          ),
        );
      }
    } catch (error) {
      debugPrint('Send OTP error: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backend connection failed. Check Node.js server.'),
        ),
      );
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.eco, color: Colors.green, size: 75),
              const SizedBox(height: 15),
              const Text(
                'Welcome to Farm2Home',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Select your role'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Customer'),
                      selected: role == 'Customer',
                      onSelected: (_) => setState(() => role = 'Customer'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Farmer'),
                      selected: role == 'Farmer',
                      onSelected: (_) => setState(() => role = 'Farmer'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: sending ? null : continueLogin,
                  child: Text(sending ? 'Sending...' : 'Send OTP'),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Testing mode: OTP will appear in the backend terminal.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= OTP SCREEN =================

class OtpScreen extends StatefulWidget {
  final String phone;
  final String role;

  const OtpScreen({
    super.key,
    required this.phone,
    required this.role,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpController = TextEditingController();

  bool verifying = false;
  bool resending = false;
  int resendSeconds = 30;
  Timer? resendTimer;

  @override
  void initState() {
    super.initState();
    startResendTimer();
  }

  void startResendTimer() {
    resendTimer?.cancel();
    resendSeconds = 30;

    resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (resendSeconds <= 1) {
        timer.cancel();
        setState(() => resendSeconds = 0);
      } else {
        setState(() => resendSeconds--);
      }
    });
  }

  Future<void> verifyOtp() async {
    final otp = otpController.text.trim();

    if (!RegExp(r'^\d{6}$').hasMatch(otp)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid 6-digit OTP')),
      );
      return;
    }

    setState(() => verifying = true);

    try {
      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/api/verify-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'phone': widget.phone,
              'otp': otp,
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (!mounted) return;

      if (response.statusCode == 200) {
        userPhone = widget.phone;

        if (widget.role == 'Farmer') {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const FarmerDashboard(),
            ),
            (route) => false,
          );
        } else {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const CustomerMainScreen(),
            ),
            (route) => false,
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Incorrect or expired OTP. Please try again. ${response.body}',
            ),
          ),
        );
      }
    } catch (error) {
      debugPrint('Verify OTP error: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backend connection failed. Check Node.js server.'),
        ),
      );
    } finally {
      if (mounted) setState(() => verifying = false);
    }
  }

  Future<void> resendOtp() async {
    if (resendSeconds > 0 || resending) return;

    setState(() => resending = true);

    try {
      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/api/send-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'phone': widget.phone}),
          )
          .timeout(const Duration(seconds: 30));

      if (!mounted) return;

      if (response.statusCode == 200) {
        startResendTimer();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('New OTP generated. Check backend terminal.'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not resend OTP: ${response.body}'),
          ),
        );
      }
    } catch (error) {
      debugPrint('Resend OTP error: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backend connection failed. Check Node.js server.'),
        ),
      );
    } finally {
      if (mounted) setState(() => resending = false);
    }
  }

  @override
  void dispose() {
    resendTimer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTP Verification')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.verified_user, size: 75, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                'Verify Your Number',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('Phone: ${widget.phone}'),
              const SizedBox(height: 25),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  labelText: 'Enter OTP',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: verifying ? null : verifyOtp,
                  child: Text(verifying ? 'Verifying...' : 'Verify & Login'),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: resendSeconds == 0 && !resending
                    ? resendOtp
                    : null,
                child: Text(
                  resending
                      ? 'Resending...'
                      : resendSeconds > 0
                          ? 'Resend OTP in $resendSeconds seconds'
                          : 'Resend OTP',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= CUSTOMER NAVIGATION =================

class CustomerMainScreen extends StatefulWidget {
  const CustomerMainScreen({super.key});

  @override
  State<CustomerMainScreen> createState() => _CustomerMainScreenState();
}

class _CustomerMainScreenState extends State<CustomerMainScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const CustomerHomeScreen(),
      const CartScreen(),
      const CustomerOrdersScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: cartVersion,
        builder: (context, version, child) {
          final count = cart.fold<int>(
            0,
            (sum, item) => sum + item.quantity,
          );

          return NavigationBar(
            selectedIndex: index,
            onDestinationSelected: (value) {
              setState(() => index = value);
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                label: translateText('Home'),
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                label: translateText('Cart'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_outlined),
                label: translateText('Orders'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                label: translateText('Profile'),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ================= CUSTOMER HOME =================

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final searchController = TextEditingController();
  String category = 'All';

  final categories = [
    'All',
    'Grains',
    'Pulses',
    'Vegetables',
    'Fruits',
    'Essentials',
  ];

  @override
  void initState() {
    super.initState();
    fetchProductsFromBackend();
  }

  // One products method only. Supports a JSON list or {products: []}.
  Future<void> fetchProductsFromBackend() async {
    try {
      final response = await http
          .get(Uri.parse('$apiBaseUrl/api/products'))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body);
      final List<dynamic> data;

      if (decoded is List) {
        data = decoded;
      } else if (decoded is Map && decoded['products'] is List) {
        data = decoded['products'] as List<dynamic>;
      } else {
        throw const FormatException('Invalid products response');
      }

      final fetchedProducts = data.map((item) {
        final product = Map<String, dynamic>.from(item as Map);
        final name = product['name']?.toString() ?? '';

        final matches = products.where(
          (p) => p.name.toLowerCase() == name.toLowerCase(),
        );
        final previous = matches.isNotEmpty ? matches.first : null;

        final rawPrice = product['price'];
        final rawStock = product['stock'];

        return Product(
          id: product['id']?.toString() ?? previous?.id ?? '',
          name: name,
          category: product['category']?.toString() ??
              previous?.category ??
              'Essentials',
          price: rawPrice is num
              ? rawPrice.toDouble()
              : double.tryParse(rawPrice?.toString() ?? '') ?? 0,
          stock: rawStock is num
              ? rawStock.toInt()
              : int.tryParse(rawStock?.toString() ?? '') ??
                  previous?.stock ??
                  0,
          emoji: product['emoji']?.toString() ??
              previous?.emoji ??
              '🌱',
        );
      }).where((p) => p.name.isNotEmpty).toList();

      if (!mounted) return;

      products
        ..clear()
        ..addAll(fetchedProducts);

      setState(() {});
      debugPrint('Loaded ${products.length} products');
    } catch (error) {
      debugPrint('Products API error: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Backend connection failed. Showing saved sample products.',
          ),
        ),
      );
    }
  }

  void addToCart(Product product) {
    if (product.stock <= 0) return;

    final found = cart.where(
      (item) => item.product.id == product.id,
    );

    if (found.isNotEmpty) {
      if (found.first.quantity >= product.stock) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Maximum available stock reached'),
          ),
        );
        return;
      }
      found.first.quantity++;
    } else {
      cart.add(CartItem(product: product));
    }

    refreshCart();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((p) {
      return (category == 'All' || p.category == category) &&
          p.name.toLowerCase().contains(
                searchController.text.toLowerCase(),
              );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Farm2Home 🌱',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade800, Colors.green.shade500],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fresh from Farm',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Good food starts with good farmers.',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Search rice, vegetables, fruits...',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Categories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categories.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: category == c,
                    onSelected: (_) => setState(() => category = c),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Available Products',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .62,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final p = filtered[index];

              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: double.infinity,
                            child: Image.network(
                              productPhotoUrl(p.name),
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: const Color(0xFFF1F5E9),
                                alignment: Alignment.center,
                                child: Text(
                                  p.emoji,
                                  style: const TextStyle(fontSize: 55),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        '₹${p.price.toStringAsFixed(0)} / kg',
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Stock: ${p.stock}'),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: p.stock > 0 ? () => addToCart(p) : null,
                          child: const Text('Add to Cart'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ================= CART SCREEN =================

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String paymentMethod = 'Cash on Delivery';

  double get itemTotal => cart.fold<double>(
        0,
        (sum, item) => sum + item.product.price * item.quantity,
      );

  void changeQuantity(CartItem item, int amount) {
    final value = item.quantity + amount;

    if (value <= 0) {
      cart.remove(item);
    } else if (value <= item.product.stock) {
      item.quantity = value;
    }

    refreshCart();
  }

  void placeOrder() {
    if (cart.isEmpty) return;

    if (userAddress.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add your delivery address first'),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EditProfileScreen(),
        ),
      );
      return;
    }

    for (final item in cart) {
      if (item.quantity > item.product.stock) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${item.product.name} stock is not enough'),
          ),
        );
        return;
      }
    }

    final lines = cart.map((item) {
      return OrderLine(
        product: item.product,
        productName: item.product.name,
        price: item.product.price,
        quantity: item.quantity,
      );
    }).toList();

    for (final item in cart) {
      item.product.stock -= item.quantity;
    }

    orders.insert(
      0,
      OrderModel(
        id: 'F2H${orderCounter++}',
        customerName: userName.isEmpty ? 'Customer' : userName,
        phone: userPhone,
        address: userAddress,
        items: lines,
        status: 'New',
        paymentMethod: paymentMethod,
        paymentStatus: 'Pending',
        date: DateTime.now(),
      ),
    );

    cart.clear();
    refreshCart();
    refreshOrders();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const OrderSuccessScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: ValueListenableBuilder<int>(
        valueListenable: cartVersion,
        builder: (context, version, child) {
          if (cart.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 75,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 19),
                  ),
                  Text('Add products to start shopping'),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    ...cart.map((item) {
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: Text(
                            item.product.emoji,
                            style: const TextStyle(fontSize: 32),
                          ),
                          title: Text(
                            item.product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '₹${item.product.price} × ${item.quantity} = ₹${(item.product.price * item.quantity).toStringAsFixed(2)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => changeQuantity(item, -1),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                onPressed: () => changeQuantity(item, 1),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 12),
                    const Text(
                      'Payment Method',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    RadioListTile<String>(
                      value: 'Cash on Delivery',
                      groupValue: paymentMethod,
                      title: const Text('Cash on Delivery'),
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => paymentMethod = v);
                        }
                      },
                    ),
                    RadioListTile<String>(
                      value: 'UPI',
                      groupValue: paymentMethod,
                      title: const Text('UPI (Demo)'),
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => paymentMethod = v);
                        }
                      },
                    ),
                    const Divider(),
                    priceRow('Items Total', itemTotal),
                    priceRow('Delivery Charge', deliveryCharge),
                    const Divider(),
                    priceRow(
                      'Grand Total',
                      itemTotal + deliveryCharge,
                      bold: true,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'UPI is a demo option. Real payment is not collected.',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: placeOrder,
                    child: Text(
                      'Place Order • ₹${(itemTotal + deliveryCharge).toStringAsFixed(2)}',
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ================= PRICE ROW =================

Widget priceRow(
  String title,
  double amount, {
  bool bold = false,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          '₹${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}

// ================= ORDER SUCCESS =================

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 90),
              const SizedBox(height: 20),
              const Text(
                'Order Placed Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('Thank you for shopping with Farm2Home.'),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CustomerMainScreen(),
                      ),
                      (_) => false,
                    );
                  },
                  child: const Text('Continue Shopping'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= CUSTOMER ORDERS =================

class CustomerOrdersScreen extends StatefulWidget {
  const CustomerOrdersScreen({super.key});

  @override
  State<CustomerOrdersScreen> createState() =>
      _CustomerOrdersScreenState();
}

class _CustomerOrdersScreenState extends State<CustomerOrdersScreen> {
  Future<void> cancelOrder(OrderModel order) async {
    if (order.status != 'New' && order.status != 'Confirmed') return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel Order?'),
        content: Text('Do you want to cancel order ${order.id}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('No'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    for (final item in order.items) {
      item.product.stock += item.quantity;
    }

    order.status = 'Cancelled';
    order.paymentStatus = 'Cancelled';
    refreshOrders();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your order has been cancelled')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ValueListenableBuilder<int>(
        valueListenable: orderVersion,
        builder: (context, version, child) {
          final list = orders.where((o) => o.phone == userPhone).toList();

          if (list.isEmpty) {
            return const Center(child: Text('You have no orders yet'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final order = list[index];
              final canCancel =
                  order.status == 'New' || order.status == 'Confirmed';

              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Order ${order.id}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            order.status,
                            style: TextStyle(
                              color: order.status == 'Cancelled'
                                  ? Colors.red
                                  : Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      ...order.items.map(
                        (item) => Text(
                          '${item.productName} × ${item.quantity} = ₹${item.total.toStringAsFixed(0)}',
                        ),
                      ),
                      const Divider(),
                      priceRow('Items Total', order.itemTotal),
                      priceRow('Delivery Charge', deliveryCharge),
                      priceRow('Total', order.total, bold: true),
                      Text('Payment: ${order.paymentMethod}'),
                      Text('Payment Status: ${order.paymentStatus}'),
                      Text('Address: ${order.address}'),
                      if (canCancel)
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => cancelOrder(order),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            child: const Text('Cancel Order'),
                          ),
                        ),
                      if (order.status == 'Cancelled')
                        const Text(
                          'This order was cancelled by the customer.',
                          style: TextStyle(color: Colors.red),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ================= CUSTOMER PROFILE =================

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text(
          'Are you sure you want to logout from Farm2Home?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    userPhone = '';
    userName = '';
    userAddress = '';
    cart.clear();
    refreshCart();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFFDDF0DC),
            child: Icon(Icons.person, size: 55, color: Colors.green),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              userName.isEmpty ? 'Customer' : userName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Phone Number'),
              subtitle: Text(userPhone),
            ),
          ),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Delivery Address'),
              subtitle: Text(
                userAddress.isEmpty ? 'Address not added' : userAddress,
              ),
            ),
          ),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.language, color: Colors.green),
              title: const Text('Settings'),
              subtitle: const Text('Language'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LanguageSettingsScreen(),
                  ),
                );
              },
            ),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditProfileScreen(),
                ),
              ).then((_) {
                if (mounted) setState(() {});
              });
            },
            icon: const Icon(Icons.edit),
            label: const Text('Edit Profile'),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= EDIT PROFILE =================

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController nameController;
  late final TextEditingController addressController;
  late final TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: userName);
    addressController = TextEditingController(text: userAddress);
    phoneController = TextEditingController(text: userPhone);
  }

  void save() {
    if (nameController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all details')),
      );
      return;
    }

    userName = nameController.text.trim();
    userAddress = addressController.text.trim();

    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            enabled: false,
            controller: phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: addressController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Delivery Address',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: save,
            child: const Text('Save Profile'),
          ),
        ],
      ),
    );
  }
}

// ================= LANGUAGE SETTINGS =================

class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({super.key});

  static const languages = <Map<String, String>>[
    {'code': 'en', 'name': 'English'},
    {'code': 'te', 'name': 'తెలుగు'},
    {'code': 'hi', 'name': 'हिन्दी'},
    {'code': 'ta', 'name': 'தமிழ்'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ValueListenableBuilder<String>(
        valueListenable: appLanguage,
        builder: (context, selected, _) {
          return ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const Text(
                'Choose your language',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...languages.map((language) {
                return Card(
                  child: RadioListTile<String>(
                    value: language['code']!,
                    groupValue: selected,
                    title: Text(language['name']!),
                    onChanged: (value) {
                      if (value == null) return;
                      appLanguage.value = value;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Language updated')),
                      );
                    },
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

// ================= FARMER DASHBOARD =================

class FarmerDashboard extends StatefulWidget {
  const FarmerDashboard({super.key});

  @override
  State<FarmerDashboard> createState() => _FarmerDashboardState();
}

class _FarmerDashboardState extends State<FarmerDashboard> {
  int selectedTab = 0;

  final tabs = [
    'New Orders',
    'Confirmed',
    'Delivery',
    'Completed',
    'Cancelled',
    'Payments',
    'Products & Stock',
  ];

  void logout() {
    userPhone = '';
    userName = '';
    userAddress = '';
    cart.clear();
    refreshCart();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final selected = tabs[selectedTab];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Farmer Dashboard 🌾',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LanguageSettingsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.language),
          ),
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: selectedTab == index,
                    onSelected: (_) => setState(() => selectedTab = index),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: selected == 'Products & Stock'
                ? const FarmerProductsScreen()
                : selected == 'Payments'
                    ? const FarmerPaymentsScreen()
                    : FarmerOrdersScreen(status: selected),
          ),
        ],
      ),
    );
  }
}

// ================= FARMER ORDERS =================

class FarmerOrdersScreen extends StatefulWidget {
  final String status;

  const FarmerOrdersScreen({super.key, required this.status});

  @override
  State<FarmerOrdersScreen> createState() => _FarmerOrdersScreenState();
}

class _FarmerOrdersScreenState extends State<FarmerOrdersScreen> {
  String get orderStatus {
    switch (widget.status) {
      case 'New Orders':
        return 'New';
      case 'Delivery':
        return 'Out for Delivery';
      default:
        return widget.status;
    }
  }

  void updateStatus(OrderModel order, String status) {
    order.status = status;
    refreshOrders();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: orderVersion,
      builder: (context, version, child) {
        final list = orders.where((o) => o.status == orderStatus).toList();

        if (list.isEmpty) {
          return Center(child: Text('No ${widget.status}'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final order = list[index];

            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order ${order.id}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          order.status,
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    const Text(
                      'CUSTOMER DETAILS',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text('Name: ${order.customerName}'),
                    Text('Phone: ${order.phone}'),
                    Text('Delivery Address: ${order.address}'),
                    const Divider(),
                    const Text(
                      'ORDER ITEMS',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    ...order.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${item.productName} × ${item.quantity}'),
                            Text('₹${item.total.toStringAsFixed(2)}'),
                          ],
                        ),
                      ),
                    ),
                    const Divider(),
                    priceRow('Items Total', order.itemTotal),
                    priceRow('Delivery Charge', deliveryCharge),
                    priceRow('Grand Total', order.total, bold: true),
                    const Divider(),
                    const Text(
                      'PAYMENT DETAILS',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text('Payment Method: ${order.paymentMethod}'),
                    Text('Payment Status: ${order.paymentStatus}'),
                    const SizedBox(height: 10),
                    if (order.status == 'New')
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => updateStatus(order, 'Confirmed'),
                          child: const Text('Confirm Order'),
                        ),
                      ),
                    if (order.status == 'Confirmed')
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () =>
                              updateStatus(order, 'Out for Delivery'),
                          child: const Text('Send for Delivery'),
                        ),
                      ),
                    if (order.status == 'Out for Delivery')
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => updateStatus(order, 'Completed'),
                          child: const Text('Mark as Completed'),
                        ),
                      ),
                    if (order.status == 'Cancelled')
                      const Text(
                        'Cancelled by customer',
                        style: TextStyle(color: Colors.red),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ================= FARMER PAYMENTS =================

class FarmerPaymentsScreen extends StatelessWidget {
  const FarmerPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: orderVersion,
      builder: (context, version, child) {
        final validOrders =
            orders.where((o) => o.status != 'Cancelled').toList();

        final totalSales = validOrders.fold<double>(
          0,
          (sum, order) => sum + order.total,
        );

        final paid = validOrders
            .where((o) => o.paymentStatus == 'Paid')
            .fold<double>(0, (sum, order) => sum + order.total);

        final pending = validOrders
            .where((o) => o.paymentStatus == 'Pending')
            .fold<double>(0, (sum, order) => sum + order.total);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Payment Dashboard',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: paymentCard(
                    'Total Orders',
                    '${validOrders.length}',
                    Icons.shopping_bag,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: paymentCard(
                    'Total Sales',
                    '₹${totalSales.toStringAsFixed(0)}',
                    Icons.currency_rupee,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: paymentCard(
                    'Paid Amount',
                    '₹${paid.toStringAsFixed(0)}',
                    Icons.check_circle,
                    Colors.teal,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: paymentCard(
                    'Pending',
                    '₹${pending.toStringAsFixed(0)}',
                    Icons.pending_actions,
                    Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'Order-wise Payment Details',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (validOrders.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No payment records yet'),
                ),
              ),
            ...validOrders.map((order) {
              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            order.id,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            order.paymentStatus,
                            style: TextStyle(
                              color: order.paymentStatus == 'Paid'
                                  ? Colors.green
                                  : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Customer: ${order.customerName}'),
                      Text('Phone: ${order.phone}'),
                      Text('Payment Method: ${order.paymentMethod}'),
                      Text(
                        'Items Amount: ₹${order.itemTotal.toStringAsFixed(2)}',
                      ),
                      Text(
                        'Delivery Charge: ₹${deliveryCharge.toStringAsFixed(2)}',
                      ),
                      Text(
                        'Total Amount: ₹${order.total.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Order Status: ${order.status}'),
                      if (order.paymentStatus == 'Pending')
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              order.paymentStatus = 'Paid';
                              refreshOrders();
                            },
                            icon: const Icon(Icons.check_circle),
                            label: const Text('Mark Payment as Received'),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

Widget paymentCard(
  String title,
  String value,
  IconData icon,
  Color color,
) {
  return Card(
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

// ================= FARMER PRODUCTS & STOCK =================

class FarmerProductsScreen extends StatefulWidget {
  const FarmerProductsScreen({super.key});

  @override
  State<FarmerProductsScreen> createState() => _FarmerProductsScreenState();
}

class _FarmerProductsScreenState extends State<FarmerProductsScreen> {
  Future<void> addProduct() async {
    final name = TextEditingController();
    final price = TextEditingController();
    final stock = TextEditingController();
    String category = 'Vegetables';

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'Product Name'),
                ),
                TextField(
                  controller: price,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Price'),
                ),
                TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Stock'),
                ),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    'Grains',
                    'Vegetables',
                    'Pulses',
                    'Essentials',
                    'Fruits',
                  ].map((c) {
                    return DropdownMenuItem(value: c, child: Text(c));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => category = value);
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (result == true) {
      final p = double.tryParse(price.text.trim());
      final s = int.tryParse(stock.text.trim());

      if (name.text.trim().isEmpty || p == null || p <= 0 || s == null || s < 0) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Enter valid product details')),
          );
        }
      } else if (mounted) {
        setState(() {
          products.add(
            Product(
              id: '${productCounter++}',
              name: name.text.trim(),
              category: category,
              price: p,
              stock: s,
              emoji: '🌱',
            ),
          );
        });
      }
    }

    name.dispose();
    price.dispose();
    stock.dispose();
  }

  void updateStock(Product product) {
    final controller = TextEditingController(text: '${product.stock}');

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Update ${product.name} Stock'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'New Stock'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text.trim());

              if (value == null || value < 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter valid stock')),
                );
                return;
              }

              setState(() => product.stock = value);
              Navigator.pop(dialogContext);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  void deleteProduct(Product product) {
    final inUse = cart.any(
          (item) => item.product.id == product.id,
        ) ||
        orders.any(
          (order) => order.items.any(
            (item) => item.product.id == product.id,
          ),
        );

    if (inUse) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Product is already used in a cart or order'),
        ),
      );
      return;
    }

    setState(() => products.remove(product));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            color: Colors.white,
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 68,
                  height: 68,
                  child: Image.network(
                    productPhotoUrl(p.name),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFF1F5E9),
                      alignment: Alignment.center,
                      child: Text(
                        p.emoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                ),
              ),
              title: Text(
                p.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('₹${p.price} / kg • Stock: ${p.stock}'),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'stock') updateStock(p);
                  if (value == 'delete') deleteProduct(p);
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'stock',
                    child: Text('Update Stock'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete Product'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addProduct,
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
    );
  }
}
