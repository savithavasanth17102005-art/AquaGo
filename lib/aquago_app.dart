import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool showForm = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Google Sign-In using Google Cloud credentials
  final GoogleSignIn _googleSignIn = GoogleSignIn(
  clientId: '99582409209-kmn81r99eeprbv05j7q98g6tec6vg2cv.apps.googleusercontent.com',
  scopes: ['email', 'profile'],
);


 Future<void> _signInWithGoogle() async {
  try {
    if (kIsWeb) {
      GoogleAuthProvider provider = GoogleAuthProvider();

      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithPopup(provider);

      String name = userCredential.user?.displayName ?? "User";

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => WaterListPage(userName: name),
        ),
      );
    } else {
      final GoogleSignIn googleSignIn = GoogleSignIn();

      final GoogleSignInAccount? googleUser =
          await googleSignIn.signIn();

      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      String name = userCredential.user?.displayName ?? "User";

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => WaterListPage(userName: name),
        ),
      );
    }
  } catch (e) {
    print(e);
  }
}
void _handleLogin() {
  String email = _emailController.text.trim();
  String password = _passwordController.text.trim();

  if (email.isEmpty || password.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Enter email and password")),
    );
    return;
  }

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const WaterListPage(userName: "User"),
    ),
  );
}

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 233, 248),
      body: Center(
        child: Material(
          elevation: 12,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 700,
              maxHeight: 700,
            ),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/login_image.png',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
                const Positioned(
                  top: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      "AquaGo",
                      style: TextStyle(
                        fontFamily: "Pacifico",
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 2, 7, 87),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 500),
                    opacity: showForm ? 0.0 : 1.0,
                    child: Center(
                      child: SizedBox(
                        width: 320,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              showForm = true;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 45, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "LOGIN",
                            style: TextStyle(fontSize: 22),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: showForm ? 1.0 : 0.0,
                  child: showForm
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 320,
                                child: TextField(
                                  controller: _emailController,
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(Icons.email,
                                        color: Colors.white),
                                    hintText: "Email",
                                    hintStyle: const TextStyle(
                                        color: Colors.white70),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(25),
                                      borderSide: const BorderSide(
                                          color: Colors.white),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(25),
                                      borderSide: const BorderSide(
                                          color: Colors.white, width: 2),
                                    ),
                                    filled: true,
                                    fillColor:
                                        Colors.black.withOpacity(0.25),
                                  ),
                                  style:
                                      const TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: 320,
                                child: TextField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(Icons.lock,
                                        color: Colors.white),
                                    hintText: "Password",
                                    hintStyle: const TextStyle(
                                        color: Colors.white70),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(25),
                                      borderSide: const BorderSide(
                                          color: Colors.white),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(25),
                                      borderSide: const BorderSide(
                                          color: Colors.white, width: 2),
                                    ),
                                    filled: true,
                                    fillColor:
                                        Colors.black.withOpacity(0.25),
                                  ),
                                  style:
                                      const TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(height: 25),
                              ElevatedButton(
                                onPressed: _handleLogin,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(30),
                                  ),
                                ),
                                child: const Text(
                                  "GET STARTED",
                                  style: TextStyle(fontSize: 20),
                                ),
                              ),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: 320,
                                child: ElevatedButton.icon(
                                  onPressed: _signInWithGoogle,
                                  icon: const Icon(Icons.login),
                                  label: const Text("Sign in with Google"),
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 40, vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Keep your other pages as they are (WaterListPage, ProductDetailPage, OrderPage, OrderSuccessPage)
// No Firebase imports or code needed.

// WaterListPage and all other pages remain exactly as they were
class WaterListPage extends StatelessWidget {
  final String userName;

  const WaterListPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> waterCans = [
      {"name": "20L Water Can", "price": 400, "image": "assets/images/water20l.png"},
      {"name": "10L Water Can", "price": 200, "image": "assets/images/water10l.png"},
      {"name": "5L Water Can", "price": 100, "image": "assets/images/water5l.png"},
      {"name": "1L Water Bottle", "price": 20, "image": "assets/images/water1l.png"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome To AquaGo"),
        backgroundColor:
            const Color.fromARGB(255, 201, 226, 247).withOpacity(0.8),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.cover,
            ),
          ),
          ListView.builder(
            itemCount: waterCans.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        name: waterCans[index]["name"],
                        price: waterCans[index]["price"],
                        image: waterCans[index]["image"],
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 90,
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 250, 251, 251)
                        .withOpacity(0.6),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 120,
                        height: double.infinity,
                        padding: const EdgeInsets.all(8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            waterCans[index]["image"],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                waterCans[index]["name"],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "₹ ${waterCans[index]["price"]}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 6, 57, 98),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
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


class ProductDetailPage extends StatelessWidget {
  final String name;
  final int price;
  final String image;

  const ProductDetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color.fromARGB(255, 201, 226, 247).withOpacity(0.8),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background2.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color:Color.fromARGB(255, 192, 230, 245)
                        .withOpacity(0.6),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 4,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    image,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Price: ₹ $price",
                  style: const TextStyle(
                    fontSize: 22,
                    color: Color.fromARGB(255, 9, 53, 88),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
               ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderPage(
          productName: name,
          price: price,
          image: image,
        ),
      ),
    );
  },
  child: const Text(
    "Order Now",
    style: TextStyle(fontSize: 18),
  ),
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrderPage extends StatefulWidget {
  final String productName;
  final int price;
  final String image;

  const OrderPage({
    super.key,
    required this.productName,
    required this.price,
    required this.image,
  });

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  int quantity = 1;

  @override
  void dispose() {
    _addressController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    final addressValid = _addressController.text.trim().length > 10;
    final whatsappValid = RegExp(r'^\d{10}$').hasMatch(_whatsappController.text.trim());
    return addressValid && whatsappValid;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Delivery Details"),
        backgroundColor:
            const Color.fromARGB(255, 201, 226, 247).withOpacity(0.8),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/order.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            width: 380,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 192, 230, 245).withOpacity(0.6),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 4,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    widget.productName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Quantity Selector
                const Text(
                  "Number of Bottles",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle),
                      onPressed: () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                          });
                        }
                      },
                    ),
                    Text(
                      quantity.toString(),
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle),
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Address Field
                const Text(
                  "Delivery Address",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _addressController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Enter your full address (min 10 chars)",
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                const SizedBox(height: 20),

                /// WhatsApp Number Field
                const Text(
                  "WhatsApp Number",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _whatsappController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Enter 10-digit WhatsApp number",
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                const SizedBox(height: 25),

                /// Total Price
                Center(
                  child: Text(
                    "Total: ₹ ${widget.price * quantity}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 9, 53, 88),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// Place Order Button
                Center(
  child: ElevatedButton(
    onPressed: _isFormValid
        ? () async {
            try {
              // Save order in Firestore
              await FirebaseFirestore.instance.collection('orders').add({
                'userEmail': FirebaseAuth.instance.currentUser?.email ?? "Guest",
                'productName': widget.productName,
                'quantity': quantity,
                'address': _addressController.text.trim(),
                'whatsapp': _whatsappController.text.trim(),
                'price': widget.price * quantity,
                'orderTime': Timestamp.now(),
              });

              // Navigate to success page
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderSuccessPage(),
                ),
              );
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Failed to place order: $e")),
              );
            }
          }
        : null, // Disabled until valid // Disabled until valid
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Place Order",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/delivery.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.topCenter, // moves container to top
          child: Container(
            margin: const EdgeInsets.only(top: 100), // adjust distance from top
            width: 360,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 192, 230, 245).withOpacity(0.6),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 4,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.local_shipping, // cute delivery truck icon
                  size: 90,
                  color: Color.fromARGB(255, 5, 96, 160),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Order Placed!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Your order will be delivered soon.\n\nThank you for purchasing!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 9, 53, 88),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WaterListPage(
                          userName: "User", // provide a default or actual userName
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Back to Home",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}