import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Extiende el contenido de una columna
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 25.0),

          Image.asset("assets/images/logo.png", fit: BoxFit.fill, height: 75.0),

          Image.network(
            "https://fyeel.com.co/18607-large_default/transformador-monofasico-en-aceite-de-15-kva-13200-v-120-240-v-abb-ref-uab0119.jpg",
          ),
          Image.network(
            "https://www.tecsaqro.com.mx/wp-content/uploads/2022/02/tipos_de_postes_electricos_1.jpg",
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/item.jpg"),
              radius: 40.0,
            ),
          ),

          Text("Demo", style: TextStyle(fontSize: 50.0)),
        ],
      ),
    );
  }
}
