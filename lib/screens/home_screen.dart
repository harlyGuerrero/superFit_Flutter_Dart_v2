import 'package:flutter/material.dart';
import 'widgets/home_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  final List<Map<String, String>> categories = [
    {
      'title': 'Fresh',
      'image': 'assets/images/category_fresh.png',
    },
    {
      'title': 'Home',
      'image': 'assets/images/category_home.png',
    },
    {
      'title': 'Bakery',
      'image': 'assets/images/category_bakery.png',
    },
    {
      'title': 'Snacks',
      'image': 'assets/images/category_snacks.png',
    },
  ];

  final List<Map<String, String>> products = [
    {
      'image': 'assets/images/product_1.png',
      'title': 'Kimchi Homemade',
      'category': 'Korean',
      'type': 'Homemade',
      'distance': '0.4 km from you',
      'expiry': '2 days before expired',
      'price': '\$0',
    },
    {
      'image': 'assets/images/product_2.png',
      'title': 'Kimchi Homemade',
      'category': 'Korean',
      'type': 'Homemade',
      'distance': '0.4 km from you',
      'expiry': '2 days before expired',
      'price': '\$0',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
      ),
      body: Stack(
        children: [
          Container(
            height: 290,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF28C76F),
            ),
          ),
          Positioned(
            top: -70,
            left: -30,
            child: _buildCircle(220, Colors.white.withOpacity(0.07)),
          ),
          Positioned(
            top: -30,
            left: 120,
            child: _buildCircle(170, Colors.white.withOpacity(0.06)),
          ),
          Positioned(
            top: -20,
            right: -30,
            child: _buildCircle(180, Colors.white.withOpacity(0.07)),
          ),
          Positioned(
            top: 55,
            right: 34,
            child: _buildCircle(56, Colors.white.withOpacity(0.10)),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderTop(),
                        const SizedBox(height: 18),
                        _buildSearchBar(),
                        const SizedBox(height: 18),
                        _buildPromoCard(),
                      ],
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -16),
                    child: Column(
                      children: [
                        _buildStatsCard(),
                        const SizedBox(height: 14),
                        _buildCategoriesSection(),
                        const SizedBox(height: 8),
                        _buildNearYouSection(),
                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTop() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Your Address',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    color: Colors.white,
                    size: 18,
                  ),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      'Suite 114 91785 Sonny Manors',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_basket_outlined,
                color: Colors.white,
                size: 24,
              ),
            ),
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  '4',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF28C76F),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: const [
          Icon(
            Icons.search,
            color: Color(0xFFB8BEC7),
            size: 30,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search for delicious possibilities...',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFFC2C6CC),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Icon(
            Icons.tune,
            color: Colors.black87,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 10, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F4),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          // Positioned(
          //   left: -20,
          //   top: 8,
          //   child: Container(
          //     width: 250,
          //     height: 120,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(90),
          //       border: Border.all(
          //         color: const Color(0xFFDDE6DF),
          //         width: 6,
          //       ),
          //     ),
          //   ),
          // ),
          // Positioned(
          //   right: 12,
          //   top: 0,
          //   child: Container(
          //     width: 120,
          //     height: 180,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(80),
          //       border: Border.all(
          //         color: const Color(0xFFDDE6DF),
          //         width: 6,
          //       ),
          //     ),
          //   ),
          // ),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      RichText(
                        
                        text: const TextSpan(
                          
                          style: TextStyle(
                            fontSize: 19,
                            height: 1.25,
                            
                            color: Color(0xFF111111),
                            fontWeight: FontWeight.w700,
                          ),
                          children: [
                            TextSpan(text: 'Share the Love,\nShare a '),
                            
                            TextSpan(
                              text: 'Bite!',
                              style: TextStyle(
                                color: Color(0xFF111111),
                                backgroundColor: Color(0xFFFFC533),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Let’s create a world where no\nplate is left untouched.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: Color(0xFFB0B5BC),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF28C76F),
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: const Text(
                          'Start Sharing!',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
              ),
                    const SizedBox(height: 18),

              Image.asset(
                'assets/images/home_banner1.png',
                width: 138,
                height: 140,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _PromoDot(isActive: true),
                SizedBox(width: 6),
                _PromoDot(isActive: false),
                SizedBox(width: 6),
                _PromoDot(isActive: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: const [
          Expanded(
            child: _StatItem(
              icon: Icons.monetization_on_outlined,
              value: '107',
              label: 'Your points',
            ),
          ),
          _VerticalDivider(),
          Expanded(
            child: _StatItem(
              icon: Icons.workspace_premium_outlined,
              value: '15',
              label: 'Badges',
            ),
          ),
          _VerticalDivider(),
          Expanded(
            child: _StatItem(
              icon: Icons.route_outlined,
              value: '2',
              label: 'Missions',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
      child: Column(
        children: [
          Row(
            children: const [
              Text(
                'Categories',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Spacer(),
              Text(
                'View All',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: categories.map((category) {
              return _CategoryItem(
                title: category['title']!,
                imagePath: category['image']!,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNearYouSection() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
      child: Column(
        children: [
          Row(
            children: const [
              Text(
                'Near You',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Spacer(),
              Text(
                'View All',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...products.map(
            (product) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _ProductCard(product: product),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _PromoDot extends StatelessWidget {
  final bool isActive;

  const _PromoDot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF28C76F)
            : const Color(0xFFDADADA),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 52,
      color: const Color(0xFFF0F0F0),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          size: 20,
          color: const Color(0xFF28C76F),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 19,
            color: Color(0xFF111111),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFFB9BEC7),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const _CategoryItem({
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              color: Color(0xFFF7F7F7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                width: 34,
                height: 34,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF111111),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, String> product;

  const _ProductCard({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              product['image']!,
              width: double.infinity,
              height: 162,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Text(
                  product['category']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFC6C6C6),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '•',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFC6C6C6),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  product['type']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFC6C6C6),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    product['title']!,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF111111),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4F4EA),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    product['price']!,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF28C76F),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(
              height: 1,
              color: Color(0xFFF0F0F0),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    product['distance']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF28C76F),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  product['expiry']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFD0D0D0),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}