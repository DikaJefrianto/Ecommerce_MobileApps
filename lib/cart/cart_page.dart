import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../payment_page.dart'; 

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<dynamic> cartItems = [];
  bool isLoading = true;
  double totalHarga = 0;

  Future<void> getCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? idUser = prefs.getString('id_user');

    if (idUser == null) {
      setState(() => isLoading = false);
      return;
    }

    String url = "https://shopdika.alwaysdata.net/get_cart.php";
    // String url = "https://10.0.3.2/servershop_dika/get_cart.php";

    try {
      var response = await http.post(Uri.parse(url), body: {
        "id_user": idUser,
      });

      if (response.statusCode == 200) {
        setState(() {
          cartItems = jsonDecode(response.body);
          hitungTotal();
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
      print("Error koneksi: $e");
    }
  }

  void hitungTotal() {
    double total = 0;
    for (var item in cartItems) {
      double price = double.parse(item['price'].toString());
      double promo = double.parse(item['promo']?.toString() ?? "0");
      int qty = int.parse(item['quantity'].toString());

      double hargaYangDigunakan = (promo != 0) ? promo : price;
      total += (hargaYangDigunakan * qty);
    }
    setState(() {
      totalHarga = total;
    });
  }
  Future<void> prosesCheckout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? idUser = prefs.getString('id_user');

    
    String url = "https://shopdika.alwaysdata.net/request_payment.php";
    // String url = "https://10.0.3.2/servershop_dika/request_payment.php";

    try {
      var response = await http.post(Uri.parse(url), body: {
        "id_user": idUser ?? "",
        "total_bayar": totalHarga.toString(), 
      });

      var data = jsonDecode(response.body);

      if (data['status'] == "success") {
        // ignore: use_build_context_synchronously
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PaymentPage(url: data['redirect_url']),
          ),
        ).then((value) {
          getCart();
        });
      } else {
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal Checkout: ${data['message']}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print("Error Checkout: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Belanja",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartItems.isEmpty
              ? const Center(child: Text("Keranjang Anda Kosong"))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartItems.length,
                        itemBuilder: (context, index) {
                          final item = cartItems[index];

                          double p = double.parse(item['price'].toString());
                          double pr =
                              double.parse(item['promo']?.toString() ?? "0");
                          double hargaFix = (pr != 0) ? pr : p;

                          return Card(
                            margin: const EdgeInsets.all(8),
                            child: ListTile(
                              leading: Image.network(
                                item['images'] ?? "",
                                width: 50,
                                errorBuilder: (c, e, s) =>
                                    const Icon(Icons.image),
                              ),
                              title: Text(
                                item['names'] ?? "Produk",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text((pr != 0)
                                  ? "Rp.$pr (Promo) x ${item['quantity']}"
                                  : "Rp.$p x ${item['quantity']}"),
                              trailing: Text(
                                "Rp.${hargaFix * int.parse(item['quantity'].toString())}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 10,
                              spreadRadius: 2)
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "Total Pembayaran:",
                                style: TextStyle(fontSize: 14),
                              ),
                              Text(
                                "Rp.$totalHarga",
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 150,
                            height: 45,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              onPressed: () {
                                if (cartItems.isNotEmpty) {
                                  prosesCheckout(); 
                                }
                              },
                              child: const Text(
                                "Bayar Sekarang", 
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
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