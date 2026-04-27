import 'package:flutter/material.dart';

void main() {
  runApp(const MultiStoreApp());
}

class MultiStoreApp extends StatelessWidget {
  const MultiStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fashion App',
      theme: ThemeData(
        primaryColor: const Color(0xFF9775FA),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'sans-serif',
      ),
      home: const SignUpScreen(),
    );
  }
}

// --- مكونات مشتركة ---

class CustomTextField extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.label,
    this.icon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
        filled: true,
        fillColor: const Color(0xFFF5F6FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// --- 1. Sign Up ---

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Text("Create account",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const Text("Please enter your data to continue",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            const CustomTextField(label: "Full Name", icon: Icons.person_outline),
            const SizedBox(height: 15),
            const CustomTextField(
                label: "maryamahmoud@gmail.com",
                icon: Icons.email_outlined),
            const SizedBox(height: 15),
            const CustomTextField(
                label: "@ MaryaMahmoud",
                icon: Icons.alternate_email),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9775FA),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// --- 2. Login ---

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 50),
              const Text("Welcome",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text("Please enter your data to continue",
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              const TextField(
                decoration: InputDecoration(
                  labelText: "Username",
                  suffixIcon: Icon(Icons.check, color: Colors.green),
                ),
              ),
              const TextField(
                decoration: InputDecoration(
                  labelText: "Email",
                  suffixIcon: Icon(Icons.check, color: Colors.green),
                ),
              ),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  suffixText: "Strong",
                  suffixStyle: TextStyle(color: Colors.green),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    onPressed: () {},
                    child: const Text("Forgot password?",
                        style: TextStyle(color: Colors.red))),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Remember me"),
                  Switch(value: true, onChanged: (v) {}, activeColor: Colors.green),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9775FA),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("Login",
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. Home ---

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

List images = [
  "https://static.zara.net/assets/public/344b/2275/29f445128b3e/9fbd55cd47b8/1689697778964/1689697778964.jpg?ts=1694006977820&w=404",
  "https://images.unsplash.com/photo-1520975912253-1f5c2b8c7d1a",
  "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEigWz3x786mulrMIi1ILcNkY2NQsivytj3Mwj1sl6pP4ccG_Y4vR5rv4UjeQlTKQ9AhIlOTUyLE-N48eDJJw0k6GWgcfgv6qQVwzWc3U5LkJcAAzo4uset5ydLFebxYyfW2EjtykvBTw6lAEuRSU92DXQUOJCB4X8o2890iij3ug94rQVi2zdtWVi-zWLE/s902/%D8%AC%D9%88%D8%A7%D9%83%D8%AA-%D8%AC%D9%84%D8%AF-2024%20(2).jpg",
  "https://static.zara.net/assets/public/344b/2275/29f445128b3e/9fbd55cd47b8/1689697778964/1689697778964.jpg?ts=1694006977820&w=404",
  "https://images.unsplash.com/photo-1520975945621-3c1b9d8f2a7c",
  "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEigWz3x786mulrMIi1ILcNkY2NQsivytj3Mwj1sl6pP4ccG_Y4vR5rv4UjeQlTKQ9AhIlOTUyLE-N48eDJJw0k6GWgcfgv6qQVwzWc3U5LkJcAAzo4uset5ydLFebxYyfW2EjtykvBTw6lAEuRSU92DXQUOJCB4X8o2890iij3ug94rQVi2zdtWVi-zWLE/s902/%D8%AC%D9%88%D8%A7%D9%83%D8%AA-%D8%AC%D9%84%D8%AF-2024%20(2).jpg",
];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),
        actions: const [
          Icon(Icons.shopping_bag_outlined, color: Colors.black),
          SizedBox(width: 15)
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: Container(
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color: const Color(0xFF9775FA),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.mic, color: Colors.white),
                ),
                filled: true,
                fillColor: const Color(0xFFF5F6FA),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Choose Brand",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("View All", style: TextStyle(color: Colors.grey))
              ],
            ),
            const SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _brandItem("Adidas", Icons.electric_bolt),
                  _brandItem("Nike", Icons.check_circle),
                  _brandItem("Fila", Icons.fiber_manual_record),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("New Arrival",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("View All", style: TextStyle(color: Colors.grey))
              ],
            ),
            const SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15),
              itemCount: 6,
              itemBuilder: (context, index) => _productCard(
                "Product ${index + 1}",
                "\$${(index + 1) * 50}",
                images[index],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomNav(context),
    );
  }

  Widget _brandItem(String name, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        Icon(icon, size: 20),
        const SizedBox(width: 5),
        Text(name)
      ]),
    );
  }
}

// --- Wishlist ---

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {

List images = [
  "https://static.zara.net/assets/public/344b/2275/29f445128b3e/9fbd55cd47b8/1689697778964/1689697778964.jpg?ts=1694006977820&w=404",
  "https://images.unsplash.com/photo-1520975685405-4d4f1c3c9f3b",
  "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEigWz3x786mulrMIi1ILcNkY2NQsivytj3Mwj1sl6pP4ccG_Y4vR5rv4UjeQlTKQ9AhIlOTUyLE-N48eDJJw0k6GWgcfgv6qQVwzWc3U5LkJcAAzo4uset5ydLFebxYyfW2EjtykvBTw6lAEuRSU92DXQUOJCB4X8o2890iij3ug94rQVi2zdtWVi-zWLE/s902/%D8%AC%D9%88%D8%A7%D9%83%D8%AA-%D8%AC%D9%84%D8%AF-2024%20(2).jpg",
  "https://static.zara.net/assets/public/344b/2275/29f445128b3e/9fbd55cd47b8/1689697778964/1689697778964.jpg?ts=1694006977820&w=404",
 
];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context)),
        title: const Text("Wishlist", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        actions: const [
          Icon(Icons.shopping_bag_outlined, color: Colors.black),
          SizedBox(width: 15)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView.builder(
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15),
          itemCount: 4,
          itemBuilder: (context, index) => _productCard(
            "Wishlist ${index + 1}",
            "\$${(index + 1) * 80}",
            images[index],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNav(context, currentIndex: 1),
    );
  }
}

// --- Product Card ---

Widget _productCard(String title, String price, String imagePath) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            imagePath,
            fit: BoxFit.cover,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(title,
          style: const TextStyle(fontWeight: FontWeight.w500),
          maxLines: 2),
      Text(price,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    ],
  );
}

// --- Bottom Nav ---

Widget _bottomNav(BuildContext context, {int currentIndex = 0}) {
  return BottomNavigationBar(
    currentIndex: currentIndex,
    selectedItemColor: const Color(0xFF9775FA),
    unselectedItemColor: Colors.grey,
    showSelectedLabels: false,
    showUnselectedLabels: false,
    onTap: (index) {
      if (index == 1)
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const WishlistScreen()));
      if (index == 0)
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const HomeScreen()));
    },
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Wishlist"),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: "Cart"),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
    ],
  );
}


