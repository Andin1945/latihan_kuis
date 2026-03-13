import 'package:flutter/material.dart';
import 'order_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {

  final List menu = [
  {
    "nama": "Nasi Goreng",
    "harga": 15000,
    "gambar": "https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500"
  },
  {
    "nama": "Mie Ayam",
    "harga": 12000,
    "gambar": "https://images.unsplash.com/photo-1555126634-323283e090fa?w=500"
  },
  {
    "nama": "Sate Ayam",
    "harga": 20000,
    "gambar": "https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500"
  },
  {
    "nama": "Bakso",
    "harga": 10000,
    "gambar": "https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500"
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Halo @Alfin"),
        actions: [

          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          )

        ],
      ),

      body: Column(
        children: [

          /// BANNER
          Container(
            height: 250,
            width: double.infinity,
            child: Image.network(
              "https://images.unsplash.com/photo-1604908176997-125f25cc6f3d",
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 10),

          Text(
            "Daftar Menu",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: menu.length,
              itemBuilder: (context, index) {

                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    children: [

                      /// FOTO MENU
                      ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),
                        child: Image.network(
                          menu[index]["gambar"],
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        menu[index]["nama"],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        "Rp ${menu[index]["harga"]}",
                        style: TextStyle(color: Colors.grey[700]),
                      ),

                      SizedBox(height: 8),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        child: Text("Pesan"),
                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OrderPage(
                                nama: menu[index]["nama"],
                                harga: menu[index]["harga"],
                              ),
                            ),
                          );

                        },
                      )

                    ],
                  ),
                );

              },
            ),
          )

        ],
      ),
    );
  }
}