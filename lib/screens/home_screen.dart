import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const shopeeOrange = Color.fromRGBO(
    255,
    87,
    34,
    1,
  ); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: shopeeOrange,
        title: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Text(
                'Diskon Skincare s/d 70%',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
        actions: const [
          Icon(Icons.shopping_cart_outlined, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

     
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MenuItem(icon: Icons.phone_android, label: 'Pulsa'),
                  _MenuItem(icon: Icons.restaurant, label: 'ShopeeFood'),
                  _MenuItem(icon: Icons.card_giftcard, label: 'ShopeeVIP'),
                  _MenuItem(icon: Icons.videogame_asset, label: 'Games'),
                  _MenuItem(icon: Icons.discount, label: 'Diskon'),
                ],
              ),
            ),

            const SizedBox(height: 10),

           
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: AssetImage('assets/kaos.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 15),

            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Produk Pilihan Hari Ini 🔥',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: shopeeOrange,
                ),
              ),
            ),

            const SizedBox(height: 10),

            //  Grid Produk
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.7,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              padding: const EdgeInsets.all(10),
              children: const [
                _ProductCard(
                  image: 'assets/jeans.jpg',
                  title: 'Celana Jeans',
                  price: 'Rp 120.000',
                ),
                _ProductCard(
                  image: 'assets/shoes.jpg',
                  title: 'Sepatu Sneakers',
                  price: 'Rp 800.000',
                ),
                _ProductCard(
                  image: 'assets/kaos.jpg',
                  title: 'Kaos Polos',
                  price: 'Rp 70.000',
                ),
                _ProductCard(
                  image: 'assets/totebag.jpg',
                  title: 'Totebag Lucu',
                  price: 'Rp 45.000',
                ),
                _ProductCard(
                  image: 'assets/gel cleanser.jpg',
                  title: 'Skincare Glad to Glow',
                  price: 'Rp 95.000',
                ),
                _ProductCard(
                  image: 'assets/hijab.jpg',
                  title: 'Lozy Hijab Premium',
                  price: 'Rp 65.000',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MenuItem({required this.icon, required this.label});

  static const shopeeOrange = Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: shopeeOrange, size: 30),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const _ProductCard({
    required this.image,
    required this.title,
    required this.price,
  });

  static const shopeeOrange = Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      shadowColor: Colors.orangeAccent.withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              price,
              style: const TextStyle(
                color: shopeeOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}
