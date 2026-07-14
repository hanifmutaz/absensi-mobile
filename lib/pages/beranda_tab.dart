import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/controller/auth_controller.dart';
import 'package:uas_absensi/model/product.dart';
import 'package:uas_absensi/pages/absen_form_page.dart';
import 'package:uas_absensi/services/product_service.dart';
import 'package:uas_absensi/widgets/custom_button.dart';
import 'package:uas_absensi/widgets/section_title.dart';

class BerandaTab extends StatefulWidget {
  const BerandaTab({super.key});

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  final AuthController authController = Get.find<AuthController>();
  final ProductService productService = ProductService();

  var products = <Product>[].obs;
  var loadingProducts = true.obs;

  @override
  void initState() {
    super.initState();
    // Security API Call - profil diambil pakai token JWT dari login
    authController.loadProfile();
    loadProducts();
  }

  loadProducts() async {
    loadingProducts(true);
    var data = await productService.getProducts();
    products.assignAll(data);
    loadingProducts(false);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Widget Layout - Stack + Row + Column buat profile header
          Obx(() {
            var user = authController.currentUser.value;
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: user?.image.isNotEmpty == true
                        ? NetworkImage(user!.image)
                        : null,
                    child: user?.image.isEmpty != false
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user == null
                              ? "Memuat profil..."
                              : "${user.firstName} ${user.lastName}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(user?.email ?? ""),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          CustomButton(
            label: "Absen Sekarang",
            icon: Icons.fingerprint,
            onPressed: () => Get.to(() => AbsenFormPage()),
          ),
          const SizedBox(height: 20),
          const SectionTitle(title: "Katalog Produk (contoh REST API)"),
          Obx(
            () => loadingProducts.value
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemBuilder: (context, index) {
                      var product = products[index];
                      return Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Image.network(
                                product.thumbnail,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    "\$${product.price}",
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
