import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const shopeeOrange = Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: shopeeOrange,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Wishlist Saya',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          _WishlistItem(
            image: 'assets/shoes.jpg',
            title: 'Sepatu Sneakers',
            price: 'Rp 800.000',
          ),
          _WishlistItem(
            image: 'assets/totebag.jpg',
            title: 'Totebag Lucu',
            price: 'Rp 45.000',
          ),
          _WishlistItem(
            image: 'assets/hijab.jpg',
            title: 'Hijab Lozy Premium',
            price: 'Rp 65.000',
          ),
        ],
      ),
    );
  }
}

class _WishlistItem extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const _WishlistItem({
    required this.image,
    required this.title,
    required this.price,
  });

  static const shopeeOrange = Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 1.5,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    image,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            color: shopeeOrange,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          child: const Text(
                            'Tambah ke Keranjang',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        
        Positioned(
          right: 10,
          top: 10,
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Produk dihapus dari wishlist'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 3)],
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(
                Icons.delete_outline,
                color: Colors.black54,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
