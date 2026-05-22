import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopdika/gridbajupria.dart';
import 'package:shopdika/gridbajuwanita.dart';
import 'dart:convert';
import 'package:shopdika/gridelectronic.dart';
import 'package:shopdika/gridsepatupria.dart';
import 'package:shopdika/gridsepatuwanita.dart';
import 'package:shopdika/splashscreen.dart';
import 'package:shopdika/onboarding.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/login.dart';

import 'cart/cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchProduct = TextEditingController();
  PageController bannerController = PageController();
  List<dynamic> listProductItem = [];
  Timer? bannerTimer;
  int indexBanner = 0;

  @override
  void initState() {
    super.initState();
    bannerController.addListener(() {
      setState(() {
        indexBanner = bannerController.page?.round() ?? 0;
      });
    });
    bannerOnBoarding();
    getProducItem();
  }

  @override
  void dispose() {
    bannerTimer?.cancel();
    bannerController.dispose();
    searchProduct.dispose();
    super.dispose();
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  }

  void bannerOnBoarding() {
    bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (bannerController.hasClients) {
        if (indexBanner < 2) {
          indexBanner++;
        } else {
          indexBanner = 0;
        }
        bannerController.animateToPage(
          indexBanner,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> getProducItem() async {
    String urlProductItem =
        "https://shopdika.alwaysdata.net/allproductitem.php";
    // String urlProductItem = "https://10.0.3.2/servershop_dika/allproductitem.php";
    try {
      var response = await http.get(Uri.parse(urlProductItem));
      if (mounted) {
        setState(() {
          listProductItem = json.decode(response.body);
        });
      }
    } catch (exc) {
      if (kDebugMode) {
        print("Error: $exc");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> bannerImage = [
      "lib/images/ecommerce1.jpg",
      "lib/images/ecommerce2.jpg",
      "lib/images/ecommerce3.jpg",
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Online Shop Dika",
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green,
        centerTitle: true,
        leading: const Icon(Icons.shop, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const CartPage()));
            },
            icon: const Icon(
              Icons.shopping_cart,
              color: Colors.white,
              size: 22,
            ),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Apakah anda yakin ingin keluar?"),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Batal")),
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          logout();
                        },
                        child: const Text("Ya, Keluar",
                            style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
            },
            icon: const Icon(
              Icons.logout,
              color: Colors.white,
              size: 22,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(
              controller: searchProduct,
              decoration: const InputDecoration(
                hintText: "Search Product",
                hintStyle: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 13),
                suffixIcon: Icon(
                  Icons.filter_list,
                  color: Colors.black,
                  size: 17,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.black,
                  size: 17,
                ),
                filled: true,
                fillColor: Color.fromARGB(255, 211, 248, 212),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              height: 150,
              child: PageView.builder(
                controller: bannerController,
                itemCount: bannerImage.length,
                itemBuilder: (context, index) {
                  return Image.asset(bannerImage[index], fit: BoxFit.cover);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5),
              child: SizedBox(
                height: 90,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Card(
                      elevation: 5,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridElectronic(),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                "lib/images/electronic.png",
                                height: 45,
                                width: 45,
                              ),
                              const Text(
                                "Electronic",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridBajuPria(),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                "lib/images/manclothes.png",
                                height: 45,
                                width: 45,
                              ),
                              const Text(
                                "Baju Pria",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridSepatuPria(),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                "lib/images/manshoes.png",
                                height: 45,
                                width: 45,
                              ),
                              const Text(
                                "Sepatu Pria",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridBajuWanita(),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                "lib/images/womanclothes.png",
                                height: 45,
                                width: 45,
                              ),
                              const Text(
                                "Dress",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridSepatuWanita(),
                            ),
                          );
                        },
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                "lib/images/womanshoes.png",
                                height: 45,
                                width: 45,
                              ),
                              const Text(
                                "Heels",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                children: <Widget>[
                  const Text(
                    "Popular Product",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  if (listProductItem.isEmpty) ...[
                    const Center(
                      child: Text(
                        "No products available",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ] else ...[
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 5,
                        mainAxisSpacing: 5,
                      ),
                      itemCount: listProductItem.length,
                      itemBuilder: (context, index) {
                        final productItem = listProductItem[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => DetailElectronic(
                                  item: productItem,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            elevation: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Image.network(
                                    productItem['images'],
                                    height: 150,
                                    width: 90,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        productItem['names'],
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Color.fromARGB(255, 12, 12, 12),
                                        ),
                                      ),
                                      const SizedBox(
                                          height:
                                              5),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            "Harga",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          Text(
                                            "❤ Rp. ${productItem['price']}",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Color.fromARGB(
                                                  255, 255, 0, 0),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
