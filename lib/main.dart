import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

bool auth = false;
List<Map<String, dynamic>> cart = [];

List<Map<String, dynamic>> products = [
  {"id": 1, "name": "Produit 1", "price": 5000},
  {"id": 2, "name": "Produit 2", "price": 7000},
  {"id": 3, "name": "Produit 3", "price": 9000},
];

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Mini Shop",
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => LoginPage(),
        "/catalog": (context) => CatalogPage(),
        "/cart": (context) => CartPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name!.startsWith("/product/")) {
          var id = int.parse(settings.name!.split("/").last);
          var product = products.firstWhere((p) => p["id"] == id);
          return MaterialPageRoute(
              builder: (context) => ProductPage(product: product));
        }
        return null;
      },
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: ElevatedButton(
          child: Text("Se connecter"),
          onPressed: () {
            auth = true;
            Navigator.pushReplacementNamed(context, "/catalog");
          },
        ),
      ),
    );
  }
}

class CatalogPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (!auth) {
      return LoginPage();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Catalogue"),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, "/cart");
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];

          return ListTile(
            title: Text(product["name"]),
            subtitle: Text("${product["price"]} FCFA"),
            onTap: () {
              Navigator.pushNamed(context, "/product/${product["id"]}");
            },
          );
        },
      ),
    );
  }
}

class ProductPage extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Center(child: Text("Image Placeholder")),
            ),
            SizedBox(height: 20),
            Text(
              product["name"],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text("${product["price"]} FCFA", style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Ajouter au panier"),
              onPressed: () {
                cart.add(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Produit ajouté")),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  int getTotal() {
    int total = 0;
    for (var item in cart) {
      total += item["price"] as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Panier")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  var product = cart[index];
                  return ListTile(
                    title: Text(product["name"]),
                    subtitle: Text("${product["price"]} FCFA"),
                  );
                },
              ),
            ),
            Text(
              "Total : ${getTotal()} FCFA",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Commander"),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Commande"),
                      content: Text("Commande confirmée"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("OK"),
                        )
                      ],
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}