import 'package:flutter/material.dart';
import 'package:shopdika/auth/login.dart';
import 'package:shopdika/homepage.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  PageController boardController = PageController();
  int indexPage = 0;
  List<Map<String, String>> boardingData = [
    {
      "title": "Welcome to Dika Shop",
      "subTitle": "Your one-stop shop for all your needs.",
      "image":
          "https://pngimg.com/uploads/shopping_cart/shopping_cart_PNG7.png",
    },
    {
      "title": "Electronic Products",
      "subTitle":
          "Discover the latest and greatest in electronics at unbeatable prices.",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7rbkb-m7vog9efl6cp8d.webp",
    },
    {
      "title": "Man Shoes",
      "subTitle": "Step into style with our collection of men's shoes.",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7r98o-llulljnps90hfb@resize_w450_nl.webp",
    },
    {
      "title": "Woman Shoes",
      "subTitle": "Find the perfect pair of shoes to complete your look.",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7r98t-lr2q6fywc5yf48.webp",
    },
    {
      "title": "Man Clothes",
      "subTitle":
          "Upgrade your wardrobe with our stylish men's clothing collection.",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7ra0j-mdfq9s70onqn63@resize_w450_nl.webp",
    },
    {
      "title": "Get Started",
      "subTitle":
          " Shop now and experience the best shopping experience with Dika Shop.",
      "image":
          "https://t3.ftcdn.net/jpg/06/39/91/34/360_F_639913420_Cmi2vkh21NuQ1t0G2iJ42kKBNN85McGY.jpg",
    }
  ];

  @override
  void initState() {
    super.initState();

    boardController = PageController();
    boardController.addListener(() {
      setState(() {
        indexPage = boardController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    boardController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            child: PageView.builder(
              controller: boardController,
              itemCount: boardingData.length,
              itemBuilder: (context, index) {
                return OnBoardingLayout(
                  title: "${boardingData[index]['title']}",
                  subTitle: "${boardingData[index]['subTitle']}",
                  image: "${boardingData[index]['image']}",
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                indexPage == boardingData.length - 1
                    ? TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                        child: Text("Get Started"))
                    : Text(""),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(
                      boardingData.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: indexPage == index ? Colors.blue : Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                IconButton(onPressed: (){
                  if(indexPage == boardingData.length -1){
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  } else {
                    boardController.nextPage(
                      duration: const Duration(milliseconds: 100),
                      curve: Curves.easeIn,
                    );
                  }
                }, icon: Icon(Icons.arrow_forward)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnBoardingLayout extends StatelessWidget {
  const OnBoardingLayout({
    super.key,
    required this.title,
    required this.subTitle,
    required this.image,
  });
  final String title;
  final String subTitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Image.network(image, height: 350, width: 250),
        const SizedBox(
          height: 20,
        ),
        Text(
          title,
          style: const TextStyle(
              color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subTitle,
            style: const TextStyle(
                color: Colors.grey, fontSize: 17, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}
