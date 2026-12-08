
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as material;
import 'package:http/http.dart' as http;

// ================= APP LANGUAGE / TRANSLATIONS =================
// Language changes rebuild the app and translate Text widgets across customer
// and farmer screens. Product/user-entered data remains unchanged.
final ValueNotifier<String> appLanguage = ValueNotifier<String>('en');

const Map<String, Map<String, String>> _translations = {
  'te': {
    'Freshness Straight From The Farm':'పొలం నుంచి నేరుగా తాజాదనం',
    'Healthy food, happy farmers and fresh products delivered to your home.':'ఆరోగ్యకరమైన ఆహారం, సంతోషమైన రైతులు, తాజా ఉత్పత్తులు మీ ఇంటికే.',
    'From Farmers. For Families.':'రైతుల నుంచి కుటుంబాల కోసం.',
    'No Middlemen • Fresh Quality • Fair Prices':'మధ్యవర్తులు లేరు • తాజా నాణ్యత • సరైన ధరలు',
    'Login':'లాగిన్', 'Welcome to Farm2Home':'Farm2Home కి స్వాగతం',
    'Select your role':'మీ పాత్రను ఎంచుకోండి', 'Customer':'వినియోగదారు', 'Farmer':'రైతు',
    'Phone Number':'ఫోన్ నంబర్', 'Testing mode: OTP will appear in the backend terminal.':'టెస్టింగ్: OTP బ్యాక్‌ఎండ్ టెర్మినల్‌లో కనిపిస్తుంది.',
    'Send OTP':'OTP పంపండి', 'Sending...':'పంపుతోంది...', 'OTP Verification':'OTP ధృవీకరణ',
    'Verify Your Number':'మీ నంబర్‌ను ధృవీకరించండి', 'Enter OTP':'OTP నమోదు చేయండి',
    'Verify & Login':'ధృవీకరించి లాగిన్ అవ్వండి', 'Verifying...':'ధృవీకరిస్తోంది...',
    'Resend OTP':'OTP మళ్లీ పంపండి', 'Resending...':'మళ్లీ పంపుతోంది...',
    'Farm2Home 🌱':'Farm2Home 🌱', 'Fresh from Farm':'పొలం నుంచి తాజావి',
    'Good food starts with good farmers.':'మంచి ఆహారం మంచి రైతులతో మొదలవుతుంది.',
    'Categories':'వర్గాలు', 'Available Products':'అందుబాటులో ఉన్న ఉత్పత్తులు',
    'Add to Cart':'కార్ట్‌లో చేర్చండి', 'My Cart':'నా కార్ట్', 'Your cart is empty':'మీ కార్ట్ ఖాళీగా ఉంది',
    'Add products to start shopping':'షాపింగ్ ప్రారంభించడానికి ఉత్పత్తులను చేర్చండి',
    'Payment Method':'చెల్లింపు విధానం', 'Cash on Delivery':'డెలివరీ సమయంలో నగదు',
    'UPI (Demo)':'UPI (డెమో)', 'UPI is a demo option. Real payment is not collected.':'ఇది డెమో UPI మాత్రమే. నిజమైన చెల్లింపు జరగదు.',
    'Place Order':'ఆర్డర్ చేయండి', 'Order Placed Successfully!':'ఆర్డర్ విజయవంతంగా నమోదైంది!',
    'Thank you for shopping with Farm2Home.':'Farm2Home లో కొనుగోలు చేసినందుకు ధన్యవాదాలు.',
    'Continue Shopping':'షాపింగ్ కొనసాగించండి', 'Cancel Order?':'ఆర్డర్ రద్దు చేయాలా?',
    'No':'వద్దు', 'Yes, Cancel':'అవును, రద్దు చేయండి', 'Your order has been cancelled':'మీ ఆర్డర్ రద్దు చేయబడింది',
    'My Orders':'నా ఆర్డర్లు', 'You have no orders yet':'మీకు ఇంకా ఆర్డర్లు లేవు',
    'Cancel Order':'ఆర్డర్ రద్దు చేయండి', 'This order was cancelled by the customer.':'ఈ ఆర్డర్‌ను వినియోగదారు రద్దు చేశారు.',
    'My Profile':'నా ప్రొఫైల్', 'Delivery Address':'డెలివరీ చిరునామా', 'Address not added':'చిరునామా జోడించలేదు',
    'Edit Profile':'ప్రొఫైల్ మార్చండి', 'Save Profile':'ప్రొఫైల్ సేవ్ చేయండి', 'Full Name':'పూర్తి పేరు',
    'Logout':'లాగ్ అవుట్', 'Are you sure you want to logout from Farm2Home?':'Farm2Home నుంచి లాగ్ అవుట్ కావాలనుకుంటున్నారా?',
    'Cancel':'రద్దు', 'Please fill all details':'దయచేసి అన్ని వివరాలు నమోదు చేయండి',
    'Farmer Dashboard 🌾':'రైతు డాష్‌బోర్డ్ 🌾', 'New Orders':'కొత్త ఆర్డర్లు', 'Confirmed':'ధృవీకరించినవి',
    'Delivery':'డెలివరీ', 'Completed':'పూర్తయినవి', 'Cancelled':'రద్దు చేసినవి', 'Payments':'చెల్లింపులు',
    'Products & Stock':'ఉత్పత్తులు & స్టాక్', 'CUSTOMER DETAILS':'వినియోగదారు వివరాలు', 'ORDER ITEMS':'ఆర్డర్ వస్తువులు',
    'PAYMENT DETAILS':'చెల్లింపు వివరాలు', 'Confirm Order':'ఆర్డర్ నిర్ధారించండి',
    'Send for Delivery':'డెలివరీకి పంపండి', 'Mark as Completed':'పూర్తయినట్లు గుర్తించండి',
    'Cancelled by customer':'వినియోగదారు రద్దు చేశారు', 'Payment Dashboard':'చెల్లింపుల డాష్‌బోర్డ్',
    'Order-wise Payment Details':'ఆర్డర్ వారీగా చెల్లింపు వివరాలు', 'No payment records yet':'ఇంకా చెల్లింపు వివరాలు లేవు',
    'Mark Payment as Received':'చెల్లింపు అందినట్లు గుర్తించండి', 'Add Product':'ఉత్పత్తి చేర్చండి',
    'Add':'చేర్చండి', 'Enter valid product details':'సరైన ఉత్పత్తి వివరాలు నమోదు చేయండి',
    'Update':'అప్‌డేట్', 'Enter valid stock':'సరైన స్టాక్ నమోదు చేయండి',
    'Product is already used in a cart or order':'ఈ ఉత్పత్తి ఇప్పటికే కార్ట్ లేదా ఆర్డర్‌లో ఉంది',
    'Update Stock':'స్టాక్ అప్‌డేట్ చేయండి', 'Delete Product':'ఉత్పత్తిని తొలగించండి',
    'Product Name':'ఉత్పత్తి పేరు', 'Price':'ధర', 'Stock':'స్టాక్', 'Category':'వర్గం', 'New Stock':'కొత్త స్టాక్',
    'Search rice, vegetables, fruits...':'బియ్యం, కూరగాయలు, పండ్లు వెతకండి...',
    'Enter a valid 10-digit Indian phone number':'సరైన 10 అంకెల భారతీయ ఫోన్ నంబర్ నమోదు చేయండి',
    'Enter a valid 6-digit OTP':'సరైన 6 అంకెల OTP నమోదు చేయండి',
    'Incorrect or expired OTP. Please try again.':'OTP తప్పు లేదా గడువు ముగిసింది. మళ్లీ ప్రయత్నించండి.',
    'New OTP generated. Check backend terminal.':'కొత్త OTP రూపొందించబడింది. బ్యాక్‌ఎండ్ టెర్మినల్ చూడండి.',
    'Backend connection failed. Check Node.js server.':'బ్యాక్‌ఎండ్ కనెక్షన్ విఫలమైంది. Node.js సర్వర్‌ను చూడండి.',
    'Maximum available stock reached':'అందుబాటులో ఉన్న గరిష్ఠ స్టాక్ చేరుకుంది',
    'Please add your delivery address first':'ముందుగా మీ డెలివరీ చిరునామా జోడించండి',
    'Settings':'సెట్టింగ్స్', 'Language':'భాష', 'Choose your language':'మీ భాషను ఎంచుకోండి',
    'Language updated':'భాష మార్చబడింది', 'English':'ఇంగ్లీష్', 'తెలుగు':'తెలుగు', 'हिन्दी':'హిందీ', 'தமிழ்':'తమిళం',
    'Home':'హోమ్', 'Cart':'కార్ట్', 'Orders':'ఆర్డర్లు', 'Profile':'ప్రొఫైల్',
    'LOGIN':'లాగిన్', 'For testing, check the generated OTP in your backend terminal.':'టెస్టింగ్ కోసం, బ్యాక్‌ఎండ్ టెర్మినల్‌లో వచ్చిన OTP చూడండి.',
    'Backend connection failed. Showing saved sample products.':'బ్యాక్‌ఎండ్ కనెక్షన్ విఫలమైంది. నమూనా ఉత్పత్తులను చూపిస్తున్నాం.',
    'All':'అన్నీ', 'Grains':'ధాన్యాలు', 'Essentials':'నిత్యావసరాలు', 'Pulses':'పప్పులు', 'Vegetables':'కూరగాయలు',
    'Rice':'బియ్యం', 'Wheat':'గోధుమలు', 'Sugar':'చక్కెర', 'Toor Dal':'కందిపప్పు', 'Oil':'నూనె', 'Tomatoes':'టమోటాలు', 'Potatoes':'బంగాళాదుంపలు', 'Onions':'ఉల్లిపాయలు',
  },
  'hi': {
    'Freshness Straight From The Farm':'खेत से सीधे ताज़गी',
    'Healthy food, happy farmers and fresh products delivered to your home.':'स्वस्थ भोजन, खुश किसान और ताज़े उत्पाद आपके घर तक।',
    'From Farmers. For Families.':'किसानों से, परिवारों के लिए।',
    'No Middlemen • Fresh Quality • Fair Prices':'कोई बिचौलिया नहीं • ताज़ी गुणवत्ता • उचित दाम',
    'Login':'लॉगिन', 'Welcome to Farm2Home':'Farm2Home में आपका स्वागत है', 'Select your role':'अपनी भूमिका चुनें',
    'Customer':'ग्राहक', 'Farmer':'किसान', 'Phone Number':'फ़ोन नंबर',
    'Testing mode: OTP will appear in the backend terminal.':'टेस्ट मोड: OTP बैकएंड टर्मिनल में दिखाई देगा।',
    'Send OTP':'OTP भेजें', 'Sending...':'भेज रहा है...', 'OTP Verification':'OTP सत्यापन',
    'Verify Your Number':'अपना नंबर सत्यापित करें', 'Enter OTP':'OTP दर्ज करें', 'Verify & Login':'सत्यापित करें और लॉगिन करें',
    'Verifying...':'सत्यापन हो रहा है...', 'Resend OTP':'OTP दोबारा भेजें', 'Resending...':'दोबारा भेज रहा है...',
    'Farm2Home 🌱':'Farm2Home 🌱', 'Fresh from Farm':'खेत से ताज़ा', 'Good food starts with good farmers.':'अच्छा भोजन अच्छे किसानों से शुरू होता है।',
    'Categories':'श्रेणियाँ', 'Available Products':'उपलब्ध उत्पाद', 'Add to Cart':'कार्ट में जोड़ें', 'My Cart':'मेरा कार्ट',
    'Your cart is empty':'आपका कार्ट खाली है', 'Add products to start shopping':'खरीदारी शुरू करने के लिए उत्पाद जोड़ें',
    'Payment Method':'भुगतान का तरीका', 'Cash on Delivery':'डिलीवरी पर नकद', 'UPI (Demo)':'UPI (डेमो)',
    'UPI is a demo option. Real payment is not collected.':'यह केवल डेमो UPI है। वास्तविक भुगतान नहीं लिया जाता।',
    'Place Order':'ऑर्डर करें', 'Order Placed Successfully!':'ऑर्डर सफलतापूर्वक दर्ज हुआ!',
    'Thank you for shopping with Farm2Home.':'Farm2Home से खरीदारी करने के लिए धन्यवाद।', 'Continue Shopping':'खरीदारी जारी रखें',
    'Cancel Order?':'ऑर्डर रद्द करें?', 'No':'नहीं', 'Yes, Cancel':'हाँ, रद्द करें', 'Your order has been cancelled':'आपका ऑर्डर रद्द कर दिया गया है',
    'My Orders':'मेरे ऑर्डर', 'You have no orders yet':'अभी तक आपका कोई ऑर्डर नहीं है', 'Cancel Order':'ऑर्डर रद्द करें',
    'This order was cancelled by the customer.':'यह ऑर्डर ग्राहक ने रद्द किया।', 'My Profile':'मेरी प्रोफ़ाइल',
    'Delivery Address':'डिलीवरी पता', 'Address not added':'पता नहीं जोड़ा गया', 'Edit Profile':'प्रोफ़ाइल संपादित करें',
    'Save Profile':'प्रोफ़ाइल सेव करें', 'Full Name':'पूरा नाम', 'Logout':'लॉगआउट',
    'Are you sure you want to logout from Farm2Home?':'क्या आप Farm2Home से लॉगआउट करना चाहते हैं?',
    'Cancel':'रद्द करें', 'Please fill all details':'कृपया सभी विवरण भरें', 'Farmer Dashboard 🌾':'किसान डैशबोर्ड 🌾',
    'New Orders':'नए ऑर्डर', 'Confirmed':'पुष्टि किए गए', 'Delivery':'डिलीवरी', 'Completed':'पूरे हुए', 'Cancelled':'रद्द किए गए',
    'Payments':'भुगतान', 'Products & Stock':'उत्पाद और स्टॉक', 'CUSTOMER DETAILS':'ग्राहक विवरण', 'ORDER ITEMS':'ऑर्डर की वस्तुएँ',
    'PAYMENT DETAILS':'भुगतान विवरण', 'Confirm Order':'ऑर्डर की पुष्टि करें', 'Send for Delivery':'डिलीवरी के लिए भेजें',
    'Mark as Completed':'पूरा हुआ चिह्नित करें', 'Cancelled by customer':'ग्राहक द्वारा रद्द', 'Payment Dashboard':'भुगतान डैशबोर्ड',
    'Order-wise Payment Details':'ऑर्डर के अनुसार भुगतान विवरण', 'No payment records yet':'अभी कोई भुगतान रिकॉर्ड नहीं है',
    'Mark Payment as Received':'भुगतान प्राप्त चिह्नित करें', 'Add Product':'उत्पाद जोड़ें', 'Add':'जोड़ें',
    'Enter valid product details':'सही उत्पाद विवरण दर्ज करें', 'Update':'अपडेट करें', 'Enter valid stock':'सही स्टॉक दर्ज करें',
    'Product is already used in a cart or order':'यह उत्पाद पहले से कार्ट या ऑर्डर में है', 'Update Stock':'स्टॉक अपडेट करें',
    'Delete Product':'उत्पाद हटाएँ', 'Product Name':'उत्पाद का नाम', 'Price':'कीमत', 'Stock':'स्टॉक', 'Category':'श्रेणी',
    'New Stock':'नया स्टॉक', 'Search rice, vegetables, fruits...':'चावल, सब्ज़ियाँ, फल खोजें...',
    'Enter a valid 10-digit Indian phone number':'सही 10 अंकों का भारतीय फ़ोन नंबर दर्ज करें',
    'Enter a valid 6-digit OTP':'सही 6 अंकों का OTP दर्ज करें', 'Incorrect or expired OTP. Please try again.':'OTP गलत है या समाप्त हो गया है। फिर प्रयास करें।',
    'New OTP generated. Check backend terminal.':'नया OTP बन गया है। बैकएंड टर्मिनल देखें।',
    'Backend connection failed. Check Node.js server.':'बैकएंड कनेक्शन विफल। Node.js सर्वर जाँचें।',
    'Maximum available stock reached':'अधिकतम उपलब्ध स्टॉक पहुँच गया', 'Please add your delivery address first':'पहले अपना डिलीवरी पता जोड़ें',
    'Settings':'सेटिंग्स', 'Language':'भाषा', 'Choose your language':'अपनी भाषा चुनें', 'Language updated':'भाषा बदल दी गई',
    'English':'अंग्रेज़ी', 'తెలుగు':'तेलुगु', 'हिन्दी':'हिन्दी', 'தமிழ்':'तमिल',
    'Home':'होम', 'Cart':'कार्ट', 'Orders':'ऑर्डर', 'Profile':'प्रोफ़ाइल',
    'LOGIN':'लॉगिन', 'For testing, check the generated OTP in your backend terminal.':'टेस्टिंग के लिए बैकएंड टर्मिनल में आया OTP देखें।',
    'Backend connection failed. Showing saved sample products.':'बैकएंड कनेक्शन विफल। नमूना उत्पाद दिखाए जा रहे हैं।',
    'All':'सभी', 'Grains':'अनाज', 'Essentials':'ज़रूरी सामान', 'Pulses':'दालें', 'Vegetables':'सब्ज़ियाँ',
    'Rice':'चावल', 'Wheat':'गेहूँ', 'Sugar':'चीनी', 'Toor Dal':'अरहर दाल', 'Oil':'तेल', 'Tomatoes':'टमाटर', 'Potatoes':'आलू', 'Onions':'प्याज़',
  },
  'ta': {
    'Freshness Straight From The Farm':'பண்ணையிலிருந்து நேரடியாக புத்துணர்ச்சி',
    'Healthy food, happy farmers and fresh products delivered to your home.':'ஆரோக்கியமான உணவு, மகிழ்ச்சியான விவசாயிகள், புதிய பொருட்கள் உங்கள் வீட்டிற்கு.',
    'From Farmers. For Families.':'விவசாயிகளிடமிருந்து குடும்பங்களுக்கு.',
    'No Middlemen • Fresh Quality • Fair Prices':'இடைத்தரகர் இல்லை • புதிய தரம் • நியாயமான விலை',
    'Login':'உள்நுழை', 'Welcome to Farm2Home':'Farm2Home-க்கு வரவேற்கிறோம்', 'Select your role':'உங்கள் பங்கைத் தேர்ந்தெடுக்கவும்',
    'Customer':'வாடிக்கையாளர்', 'Farmer':'விவசாயி', 'Phone Number':'தொலைபேசி எண்',
    'Testing mode: OTP will appear in the backend terminal.':'சோதனை முறை: OTP பின்தள டெர்மினலில் தோன்றும்.',
    'Send OTP':'OTP அனுப்பு', 'Sending...':'அனுப்புகிறது...', 'OTP Verification':'OTP சரிபார்ப்பு',
    'Verify Your Number':'உங்கள் எண்ணைச் சரிபார்க்கவும்', 'Enter OTP':'OTP உள்ளிடவும்', 'Verify & Login':'சரிபார்த்து உள்நுழை',
    'Verifying...':'சரிபார்க்கிறது...', 'Resend OTP':'OTP மீண்டும் அனுப்பு', 'Resending...':'மீண்டும் அனுப்புகிறது...',
    'Farm2Home 🌱':'Farm2Home 🌱', 'Fresh from Farm':'பண்ணையிலிருந்து புதியவை', 'Good food starts with good farmers.':'நல்ல உணவு நல்ல விவசாயிகளிடமிருந்து தொடங்குகிறது.',
    'Categories':'வகைகள்', 'Available Products':'கிடைக்கும் பொருட்கள்', 'Add to Cart':'கூடையில் சேர்', 'My Cart':'என் கூடை',
    'Your cart is empty':'உங்கள் கூடை காலியாக உள்ளது', 'Add products to start shopping':'ஷாப்பிங் தொடங்க பொருட்களைச் சேர்க்கவும்',
    'Payment Method':'கட்டண முறை', 'Cash on Delivery':'டெலிவரியில் பணம்', 'UPI (Demo)':'UPI (டெமோ)',
    'UPI is a demo option. Real payment is not collected.':'இது டெமோ UPI மட்டுமே. உண்மையான கட்டணம் வசூலிக்கப்படாது.',
    'Place Order':'ஆர்டர் செய்', 'Order Placed Successfully!':'ஆர்டர் வெற்றிகரமாக பதிவு செய்யப்பட்டது!',
    'Thank you for shopping with Farm2Home.':'Farm2Home-ல் வாங்கியதற்கு நன்றி.', 'Continue Shopping':'ஷாப்பிங்கைத் தொடரவும்',
    'Cancel Order?':'ஆர்டரை ரத்து செய்யவா?', 'No':'இல்லை', 'Yes, Cancel':'ஆம், ரத்து செய்', 'Your order has been cancelled':'உங்கள் ஆர்டர் ரத்து செய்யப்பட்டது',
    'My Orders':'என் ஆர்டர்கள்', 'You have no orders yet':'இன்னும் ஆர்டர்கள் இல்லை', 'Cancel Order':'ஆர்டரை ரத்து செய்',
    'This order was cancelled by the customer.':'இந்த ஆர்டர் வாடிக்கையாளரால் ரத்து செய்யப்பட்டது.', 'My Profile':'என் சுயவிவரம்',
    'Delivery Address':'டெலிவரி முகவரி', 'Address not added':'முகவரி சேர்க்கப்படவில்லை', 'Edit Profile':'சுயவிவரத்தைத் திருத்து',
    'Save Profile':'சுயவிவரத்தைச் சேமி', 'Full Name':'முழுப் பெயர்', 'Logout':'வெளியேறு',
    'Are you sure you want to logout from Farm2Home?':'Farm2Home-இலிருந்து வெளியேற விரும்புகிறீர்களா?',
    'Cancel':'ரத்து செய்', 'Please fill all details':'அனைத்து விவரங்களையும் நிரப்பவும்', 'Farmer Dashboard 🌾':'விவசாயி டாஷ்போர்டு 🌾',
    'New Orders':'புதிய ஆர்டர்கள்', 'Confirmed':'உறுதிப்படுத்தப்பட்டது', 'Delivery':'டெலிவரி', 'Completed':'முடிந்தவை', 'Cancelled':'ரத்து செய்யப்பட்டவை',
    'Payments':'கட்டணங்கள்', 'Products & Stock':'பொருட்கள் & இருப்பு', 'CUSTOMER DETAILS':'வாடிக்கையாளர் விவரங்கள்', 'ORDER ITEMS':'ஆர்டர் பொருட்கள்',
    'PAYMENT DETAILS':'கட்டண விவரங்கள்', 'Confirm Order':'ஆர்டரை உறுதிப்படுத்து', 'Send for Delivery':'டெலிவரிக்கு அனுப்பு',
    'Mark as Completed':'முடிந்ததாகக் குறி', 'Cancelled by customer':'வாடிக்கையாளரால் ரத்து செய்யப்பட்டது', 'Payment Dashboard':'கட்டண டாஷ்போர்டு',
    'Order-wise Payment Details':'ஆர்டர் வாரியான கட்டண விவரங்கள்', 'No payment records yet':'இன்னும் கட்டண பதிவுகள் இல்லை',
    'Mark Payment as Received':'கட்டணம் பெறப்பட்டதாகக் குறி', 'Add Product':'பொருளைச் சேர்', 'Add':'சேர்',
    'Enter valid product details':'சரியான பொருள் விவரங்களை உள்ளிடவும்', 'Update':'புதுப்பி', 'Enter valid stock':'சரியான இருப்பை உள்ளிடவும்',
    'Product is already used in a cart or order':'இந்தப் பொருள் ஏற்கனவே கூடையில் அல்லது ஆர்டரில் உள்ளது', 'Update Stock':'இருப்பைப் புதுப்பி',
    'Delete Product':'பொருளை நீக்கு', 'Product Name':'பொருளின் பெயர்', 'Price':'விலை', 'Stock':'இருப்பு', 'Category':'வகை',
    'New Stock':'புதிய இருப்பு', 'Search rice, vegetables, fruits...':'அரிசி, காய்கறிகள், பழங்களைத் தேடுங்கள்...',
    'Enter a valid 10-digit Indian phone number':'சரியான 10 இலக்க இந்திய தொலைபேசி எண்ணை உள்ளிடவும்',
    'Enter a valid 6-digit OTP':'சரியான 6 இலக்க OTP உள்ளிடவும்', 'Incorrect or expired OTP. Please try again.':'OTP தவறு அல்லது காலாவதியானது. மீண்டும் முயற்சிக்கவும்.',
    'New OTP generated. Check backend terminal.':'புதிய OTP உருவாக்கப்பட்டது. பின்தள டெர்மினலைப் பார்க்கவும்.',
    'Backend connection failed. Check Node.js server.':'பின்தள இணைப்பு தோல்வி. Node.js சேவையகத்தைச் சரிபார்க்கவும்.',
    'Maximum available stock reached':'கிடைக்கும் அதிகபட்ச இருப்பு எட்டப்பட்டது', 'Please add your delivery address first':'முதலில் டெலிவரி முகவரியைச் சேர்க்கவும்',
    'Settings':'அமைப்புகள்', 'Language':'மொழி', 'Choose your language':'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்', 'Language updated':'மொழி மாற்றப்பட்டது',
    'English':'ஆங்கிலம்', 'తెలుగు':'தெலுங்கு', 'हिन्दी':'இந்தி', 'தமிழ்':'தமிழ்',
    'Home':'முகப்பு', 'Cart':'கூடை', 'Orders':'ஆர்டர்கள்', 'Profile':'சுயவிவரம்',
    'LOGIN':'உள்நுழை', 'For testing, check the generated OTP in your backend terminal.':'சோதனைக்காக பின்தள டெர்மினலில் உள்ள OTP-ஐப் பார்க்கவும்.',
    'Backend connection failed. Showing saved sample products.':'பின்தள இணைப்பு தோல்வி. மாதிரி பொருட்கள் காட்டப்படுகின்றன.',
    'All':'அனைத்தும்', 'Grains':'தானியங்கள்', 'Essentials':'அத்தியாவசியங்கள்', 'Pulses':'பருப்புகள்', 'Vegetables':'காய்கறிகள்',
    'Rice':'அரிசி', 'Wheat':'கோதுமை', 'Sugar':'சர்க்கரை', 'Toor Dal':'துவரம் பருப்பு', 'Oil':'எண்ணெய்', 'Tomatoes':'தக்காளி', 'Potatoes':'உருளைக்கிழங்கு', 'Onions':'வெங்காயம்',
  },
};

String translateText(String value) {
  final lang = appLanguage.value;
  if (lang == 'en') return value;
  final dictionary = _translations[lang] ?? const <String, String>{};
  final exact = dictionary[value];
  if (exact != null) return exact;
  const dynamicPrefixes = <String, Map<String, String>>{
    'te': {'Phone: ':'ఫోన్: ', 'Stock: ':'స్టాక్: ', 'Payment: ':'చెల్లింపు: ', 'Payment Status: ':'చెల్లింపు స్థితి: ', 'Address: ':'చిరునామా: ', 'Name: ':'పేరు: ', 'Customer: ':'వినియోగదారు: ', 'Order Status: ':'ఆర్డర్ స్థితి: ', 'Payment Method: ':'చెల్లింపు విధానం: ', 'Items Amount: ':'వస్తువుల మొత్తం: ', 'Delivery Charge: ':'డెలివరీ ఛార్జీ: ', 'Total Amount: ':'మొత్తం: '},
    'hi': {'Phone: ':'फ़ोन: ', 'Stock: ':'स्टॉक: ', 'Payment: ':'भुगतान: ', 'Payment Status: ':'भुगतान स्थिति: ', 'Address: ':'पता: ', 'Name: ':'नाम: ', 'Customer: ':'ग्राहक: ', 'Order Status: ':'ऑर्डर स्थिति: ', 'Payment Method: ':'भुगतान का तरीका: ', 'Items Amount: ':'वस्तुओं की राशि: ', 'Delivery Charge: ':'डिलीवरी शुल्क: ', 'Total Amount: ':'कुल राशि: '},
    'ta': {'Phone: ':'தொலைபேசி: ', 'Stock: ':'இருப்பு: ', 'Payment: ':'கட்டணம்: ', 'Payment Status: ':'கட்டண நிலை: ', 'Address: ':'முகவரி: ', 'Name: ':'பெயர்: ', 'Customer: ':'வாடிக்கையாளர்: ', 'Order Status: ':'ஆர்டர் நிலை: ', 'Payment Method: ':'கட்டண முறை: ', 'Items Amount: ':'பொருட்களின் தொகை: ', 'Delivery Charge: ':'டெலிவரி கட்டணம்: ', 'Total Amount: ':'மொத்த தொகை: '},
  };
  for (final entry in (dynamicPrefixes[lang] ?? {}).entries) {
    if (value.startsWith(entry.key)) return '${entry.value}${value.substring(entry.key.length)}';
  }
  if (value.startsWith('Could not generate OTP: ')) {
    final prefix = lang == 'te' ? 'OTP రూపొందించలేకపోయాం: ' : lang == 'hi' ? 'OTP नहीं बन सका: ' : 'OTP உருவாக்க முடியவில்லை: ';
    return '$prefix${value.substring('Could not generate OTP: '.length)}';
  }
  if (value.startsWith('Could not resend OTP: ')) {
    final prefix = lang == 'te' ? 'OTP మళ్లీ పంపలేకపోయాం: ' : lang == 'hi' ? 'OTP दोबारा नहीं भेज सके: ' : 'OTP மீண்டும் அனுப்ப முடியவில்லை: ';
    return '$prefix${value.substring('Could not resend OTP: '.length)}';
  }
  if (value.startsWith('Update ') && value.endsWith(' Stock')) {
    final prefix = lang == 'te' ? 'స్టాక్ అప్‌డేట్: ' : lang == 'hi' ? 'स्टॉक अपडेट: ' : 'இருப்பு புதுப்பிப்பு: ';
    return '$prefix${value.substring(7, value.length - 6)}';
  }
  if (value.startsWith('No ')) {
    final status = value.substring(3);
    final translatedStatus = dictionary[status] ?? status;
    return lang == 'te' ? '$translatedStatus లేవు' : lang == 'hi' ? '$translatedStatus नहीं हैं' : '$translatedStatus இல்லை';
  }
  if (value.startsWith('Order ')) {
    final translatedOrder = lang == 'te' ? 'ఆర్డర్ ' : lang == 'hi' ? 'ऑर्डर ' : 'ஆர்டர் ';
    return value.replaceFirst('Order ', translatedOrder);
  }
  if (value.startsWith('₹') && value.contains(' / kg • Stock: ')) {
    return value.replaceAll(' / kg • Stock: ', lang == 'te' ? ' / కిలో • స్టాక్: ' : lang == 'hi' ? ' / किलो • स्टॉक: ' : ' / கிலோ • இருப்பு: ');
  }
  if (value.endsWith(' added to cart')) {
    final rawName = value.substring(0, value.length - ' added to cart'.length);
    final name = dictionary[rawName] ?? rawName;
    final suffix = lang == 'te' ? ' కార్ట్‌లో చేర్చబడింది' : lang == 'hi' ? ' कार्ट में जोड़ा गया' : ' கூடையில் சேர்க்கப்பட்டது';
    return '$name$suffix';
  }
  return value;
}

// A const-compatible Text wrapper translates every Text label at build time.
class Text extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  const Text(this.data, {super.key, this.style, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) => material.Text(
        translateText(data),
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
      );
}


void main() => runApp(const Farm2HomeApp());

// ================= GLOBAL DATA =================

const double deliveryCharge = 20;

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

final ValueNotifier<int> cartVersion = ValueNotifier<int>(0);
final ValueNotifier<int> orderVersion = ValueNotifier<int>(0);

String userPhone = '';
String userName = '';
String userAddress = '';

int productCounter = 9;
int orderCounter = 1;

void refreshCart() => cartVersion.value++;
void refreshOrders() => orderVersion.value++;

// ================= MODELS =================

class Product {
  String id, name, category, emoji;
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

// Real product photos used in customer cards and farmer stock list.
String productPhotoUrl(String productName) {
  final name = productName.toLowerCase();

  // Grains and grocery essentials
  if (name.contains('rice')) {
    return 'https://images.pexels.com/photos/13362296/pexels-photo-13362296.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (name.contains('wheat')) {
    return 'https://cdn.pixabay.com/photo/2021/03/19/07/45/cereal-grains-6106820_1280.jpg';
  }
  if (name.contains('sugar')) {
    return 'https://images.pexels.com/photos/37105582/pexels-photo-37105582.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (name.contains('toor') || name.contains('dal') || name.contains('pulse')) {
    return 'https://organicmandya.com/cdn/shop/files/TurDal_2_455a319e-0c1a-4702-8f51-37233dad5b37.jpg?v=1719136478&width=1024';
  }
  if (name.contains('oil')) {
    return 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=900&q=85';
  }

  // Fresh vegetables
  if (name.contains('tomato')) {
    return 'https://images.pexels.com/photos/4022098/pexels-photo-4022098.jpeg?auto=compress&cs=tinysrgb&w=900';
  }
  if (name.contains('potato')) {
    return 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('onion')) {
    return 'https://images.unsplash.com/photo-1508747703725-719777637510?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('carrot')) {
    return 'https://images.unsplash.com/photo-1445282768818-728615cc910a?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('cabbage')) {
    return 'https://images.unsplash.com/photo-1594282486552-05b4d80fbb9f?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('chilli') || name.contains('chili')) {
    return 'https://images.unsplash.com/photo-1588252303782-cb80119abd6d?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('brinjal') || name.contains('eggplant')) {
    return 'https://images.unsplash.com/photo-1659261200824-3f2f8e6a1f0d?auto=format&fit=crop&w=900&q=85';
  }

  // Fresh fruits
  if (name.contains('banana')) {
    return 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('apple')) {
    return 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=900&q=85';
  }
  if (name.contains('mango')) {
    return 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=900&q=85';
  }

  return 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=900&q=85';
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
  String id, customerName, phone, address;
  String status, paymentMethod, paymentStatus;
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
      items.fold<double>(0, (sum, item) => sum + item.total);

  double get total => itemTotal + deliveryCharge;
}

// ================= APP =================

class Farm2HomeApp extends StatelessWidget {
  const Farm2HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLanguage,
      builder: (context, language, child) => MaterialApp(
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
    ),
    );
  }
}

// ================= BEAUTIFUL HOME SCREEN =================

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
            child: Column(
              children: [
                const SizedBox(height: 24),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.eco, color: Colors.white, size: 35),
                    SizedBox(width: 10),
                    Text(
                      'Farm2Home',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22),
                  child: Text(
                    'Freshness Straight From The Farm',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 29,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    'Healthy food, happy farmers and fresh products delivered to your home.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Farmer photo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: SizedBox(
                      height: 310,
                      width: double.infinity,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1592982537447-6f2a6a0a5f8f?auto=format&fit=crop&w=1000&q=85',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.green.shade200,
                            child: const Center(
                              child: Icon(
                                Icons.agriculture,
                                size: 100,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Fresh fruits and vegetables photo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: SizedBox(
                      height: 205,
                      width: double.infinity,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1000&q=85',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.white,
                            alignment: Alignment.center,
                            child: const Text(
                              '🥬 🍅 🥕 🍎 🍇 🥦',
                              style: TextStyle(fontSize: 38),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'From Farmers. For Families.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),

                // LOGIN BUTTON - manual navigation only
                SizedBox(
                  width: 230,
                  height: 54,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF176333),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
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
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'No Middlemen • Fresh Quality • Fair Prices',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 25),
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
           Uri.parse('https://YOUR-RENDER-URL.onrender.com/api/send-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'phone': phone}),
          )
          .timeout(const Duration(seconds: 10));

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
          SnackBar(content: Text('Could not generate OTP: ${response.body}')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backend connection failed. Check Node.js server.'),
        ),
      );
      debugPrint('Send OTP error: $error');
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
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.eco, color: Colors.green, size: 75),
                const SizedBox(height: 12),
                const Text(
                  'Welcome to Farm2Home',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select your role',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Customer'),
                        selected: role == 'Customer',
                        onSelected: (_) =>
                            setState(() => role = 'Customer'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Farmer'),
                        selected: role == 'Farmer',
                        onSelected: (_) =>
                            setState(() => role = 'Farmer'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  decoration: InputDecoration(
                    labelText: translateText('Phone Number'),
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
    setState(() => resendSeconds = 30);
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

  Future<void> resendOtp() async {
    if (resendSeconds > 0 || resending) return;
    setState(() => resending = true);
    try {
      final response = await http.post(
        Uri.parse('http://localhost:5000/api/send-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'phone': widget.phone}),
      ).timeout(const Duration(seconds: 10));
      if (!mounted) return;
      if (response.statusCode == 200) {
        otpController.clear();
        startResendTimer();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('New OTP generated. Check backend terminal.')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not resend OTP: ${response.body}')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backend connection failed. Check Node.js server.')),
      );
      debugPrint('Resend OTP error: $error');
    } finally {
      if (mounted) setState(() => resending = false);
    }
  }

  Future<void> verify() async {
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
            Uri.parse('http://localhost:5000/api/verify-otp'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'phone': widget.phone, 'otp': otp}),
          )
          .timeout(const Duration(seconds: 10));

      if (!mounted) return;

      if (response.statusCode == 200) {
        userPhone = widget.phone;

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => widget.role == 'Farmer'
                ? const FarmerDashboard()
                : const CustomerMainScreen(),
          ),
          (_) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Incorrect or expired OTP. Please try again.'),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backend connection failed. Check Node.js server.'),
        ),
      );
      debugPrint('Verify OTP error: $error');
    } finally {
      if (mounted) setState(() => verifying = false);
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
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 65, color: Colors.green),
            const SizedBox(height: 15),
            const Text(
              'Verify Your Number',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            Text('Phone: ${widget.phone}'),
            const SizedBox(height: 12),
            const Text(
              'For testing, check the generated OTP in your backend terminal.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),
            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: translateText('Enter OTP'),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: verifying ? null : verify,
                child: Text(verifying ? 'Verifying...' : 'Verify & Login'),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: (resendSeconds == 0 && !resending) ? resendOtp : null,
              child: Text(
                resending
                    ? 'Resending...'
                    : resendSeconds > 0
                        ? 'Resend OTP in ${resendSeconds}s'
                        : 'Resend OTP',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CUSTOMER NAVIGATION =================

class CustomerMainScreen extends StatefulWidget {
  const CustomerMainScreen({super.key});

  @override
  State<CustomerMainScreen> createState() =>
      _CustomerMainScreenState();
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
      body: IndexedStack(
        index: index,
        children: pages,
      ),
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
  State<CustomerHomeScreen> createState() =>
      _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final searchController = TextEditingController();
  String category = 'All';

  @override
  void initState() {
    super.initState();
    fetchProductsFromBackend();
  }

  // Fetch products from the Node.js backend.
  // This URL is for Flutter Web running in Chrome on the same computer.
  Future<void> fetchProductsFromBackend() async {
    try {
      final response = await http
          .get(Uri.parse('http://localhost:5000/api/products'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Server returned ${response.statusCode}');
      }

      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;

      final fetchedProducts = data.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value as Map<String, dynamic>;
        final productName = item['name'].toString();

        // Preserve the existing category, stock and emoji for known products.
        final matches = products
            .where((p) => p.name.toLowerCase() == productName.toLowerCase())
            .toList();
        final previous = matches.isNotEmpty ? matches.first : null;

        return Product(
          id: item['id']?.toString() ?? previous?.id ?? '${index + 1}',
          name: productName,
          category: item['category']?.toString() ??
              previous?.category ??
              'Essentials',
          price: (item['price'] as num).toDouble(),
          stock: (item['stock'] as num?)?.toInt() ?? previous?.stock ?? 0,
          emoji: item['emoji']?.toString() ?? previous?.emoji ?? '🌱',
        );
      }).toList();

      if (!mounted) return;

      products
        ..clear()
        ..addAll(fetchedProducts);

      setState(() {});
      debugPrint('Loaded ${fetchedProducts.length} products from backend');
    } catch (error) {
      debugPrint('Could not load products from backend: $error');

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

  final categories = [
    'All',
    'Grains',
    'Pulses',
    'Vegetables',
    'Fruits',
    'Essentials',
  ];

  void addToCart(Product product) {
    if (product.stock <= 0) return;

    final found = cart.where(
      (item) => item.product.id == product.id,
    );

    if (found.isNotEmpty) {
      if (found.first.quantity >= product.stock) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Maximum available stock reached')),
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
                colors: [
                  Colors.green.shade800,
                  Colors.green.shade500,
                ],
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
            decoration: InputDecoration(
              hintText: translateText('Search rice, vegetables, fruits...'),
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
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
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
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
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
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
                          onPressed:
                              p.stock > 0 ? () => addToCart(p) : null,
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
                                onPressed: () =>
                                    changeQuantity(item, -1),
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                ),
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                onPressed: () =>
                                    changeQuantity(item, 1),
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                ),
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
                      onChanged: (v) =>
                          setState(() => paymentMethod = v!),
                    ),
                    RadioListTile<String>(
                      value: 'UPI',
                      groupValue: paymentMethod,
                      title: const Text('UPI (Demo)'),
                      onChanged: (v) =>
                          setState(() => paymentMethod = v!),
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
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 90,
              ),
              const SizedBox(height: 20),
              const Text(
                'Order Placed Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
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
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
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
          final list = orders
              .where((o) => o.phone == userPhone)
              .toList();

          if (list.isEmpty) {
            return const Center(
              child: Text('You have no orders yet'),
            );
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

  // LOGOUT FUNCTION - ADDED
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
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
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

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const SplashScreen(),
      ),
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
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSettingsScreen())),
            ),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditProfileScreen(),
                ),
              ).then((_) => setState(() {}));
            },
            icon: const Icon(Icons.edit),
            label: const Text('Edit Profile'),
          ),

          // LOGOUT BUTTON - ONLY IN MY PROFILE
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

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: userName);
    addressController = TextEditingController(text: userAddress);
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    super.dispose();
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: translateText('Full Name'),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            enabled: false,
            controller: TextEditingController(text: userPhone),
            decoration: InputDecoration(
              labelText: translateText('Phone Number'),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: addressController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: translateText('Delivery Address'),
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
    {'code': 'en', 'name': 'English', 'native': 'English'},
    {'code': 'te', 'name': 'తెలుగు', 'native': 'తెలుగు'},
    {'code': 'hi', 'name': 'हिन्दी', 'native': 'हिन्दी'},
    {'code': 'ta', 'name': 'தமிழ்', 'native': 'தமிழ்'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ValueListenableBuilder<String>(
        valueListenable: appLanguage,
        builder: (context, selected, _) => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('Choose your language', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...languages.map((language) => Card(
              child: RadioListTile<String>(
                value: language['code']!,
                groupValue: selected,
                title: Text(language['name']!),
                subtitle: Text(language['native']!),
                onChanged: (value) {
                  if (value == null) return;
                  appLanguage.value = value;
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Language updated')));
                },
              ),
            )),
          ],
        ),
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
            tooltip: translateText('Settings'),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSettingsScreen())),
            icon: const Icon(Icons.language),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const SplashScreen(),
                ),
                (_) => false,
              );
            },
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
                    onSelected: (_) =>
                        setState(() => selectedTab = index),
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
  State<FarmerOrdersScreen> createState() =>
      _FarmerOrdersScreenState();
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
        final list =
            orders.where((o) => o.status == orderStatus).toList();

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
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item.productName} × ${item.quantity}',
                            ),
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
                          onPressed: () =>
                              updateStatus(order, 'Confirmed'),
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
                          onPressed: () =>
                              updateStatus(order, 'Completed'),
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
          (sum, o) => sum + o.total,
        );

        final paid = validOrders
            .where((o) => o.paymentStatus == 'Paid')
            .fold<double>(0, (sum, o) => sum + o.total);

        final pending = validOrders
            .where((o) => o.paymentStatus == 'Pending')
            .fold<double>(0, (sum, o) => sum + o.total);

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
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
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
  State<FarmerProductsScreen> createState() =>
      _FarmerProductsScreenState();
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
                  decoration: InputDecoration(
                    labelText: translateText('Product Name'),
                  ),
                ),
                TextField(
                  controller: price,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: translateText('Price')),
                ),
                TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: translateText('Stock')),
                ),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: InputDecoration(labelText: translateText('Category')),
                  items: [
                    'Grains',
                    'Vegetables',
                    'Pulses',
                    'Essentials',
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

      if (name.text.trim().isEmpty ||
          p == null ||
          p <= 0 ||
          s == null ||
          s < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter valid product details')),
        );
      } else {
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
          decoration: InputDecoration(labelText: translateText('New Stock')),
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
    final inUse =
        cart.any((item) => item.product.id == product.id) ||
        orders.any(
          (o) => o.items.any(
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
                    errorBuilder: (context, error, stackTrace) =>
                        Container(
                      color: const Color(0xFFF1F5E9),
                      alignment: Alignment.center,
                      child: Text(p.emoji, style: const TextStyle(fontSize: 32)),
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

