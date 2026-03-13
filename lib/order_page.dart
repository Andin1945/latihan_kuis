import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {

  final String nama;
  final int harga;

  OrderPage({required this.nama, required this.harga});

  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {

  TextEditingController jumlahController = TextEditingController();

  int totalHarga = 0;

  void hitungTotal() {

    int jumlah = int.tryParse(jumlahController.text) ?? 0;

    setState(() {
      totalHarga = jumlah * widget.harga;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Detail Order"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              height: 180,
              width: double.infinity,
              child: Image.network(
                "https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500",
                fit: BoxFit.contain,
              ),
            ),

            SizedBox(height: 15),

            Text(
              widget.nama,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Harga: Rp ${widget.harga}",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 20),

            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Masukkan Jumlah",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: hitungTotal,
                child: Text("Submit"),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Total Harga: Rp $totalHarga",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}