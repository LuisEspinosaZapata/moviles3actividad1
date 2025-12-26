import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


import 'package:firebase_database/firebase_database.dart';


class Productos extends StatelessWidget {
  const Productos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Productos tecnológicos"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // IMAGEN
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                "https://4kwallpapers.com/images/walls/thumbs_3t/9406.png",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // FORMULARIO
            const Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: FormularioProducto(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FormularioProducto extends StatefulWidget {
  const FormularioProducto({super.key});

  @override
  State<FormularioProducto> createState() => _FormularioProductoState();
}

class _FormularioProductoState extends State<FormularioProducto> {
  final TextEditingController titulo = TextEditingController();
  final TextEditingController descripcion = TextEditingController();
  final TextEditingController precio = TextEditingController();
  final TextEditingController unidades = TextEditingController();
  final TextEditingController link = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Registrar producto",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        campo(titulo, "Título", Icons.devices),
        campo(descripcion, "Descripción", Icons.description),
        campo(precio, "Precio", Icons.attach_money,
            tipo: TextInputType.number),
        campo(unidades, "Unidades", Icons.numbers,
            tipo: TextInputType.number),
        campo(link, "Link o imagen", Icons.link),

        const SizedBox(height: 20),

        ElevatedButton.icon(
          onPressed: guardarProducto,
          icon: const Icon(Icons.save),
          label: const Text(
            "Guardar producto",
            style: TextStyle(fontSize: 18),
          ),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }

  Widget campo(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType tipo = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: tipo,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // 🔥 GUARDAR EN FIREBASE
  Future<void> guardarProducto() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      DatabaseReference ref = FirebaseDatabase.instance
          .ref("productos/${user.uid}")
          .push();

      await ref.set({
        "titulo": titulo.text,
        "descripcion": descripcion.text,
        "precio": precio.text,
        "unidades": unidades.text,
        "link": link.text,
        "fecha": DateTime.now().toString(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Producto guardado correctamente"),
          backgroundColor: Colors.green,
        ),
      );

      titulo.clear();
      descripcion.clear();
      precio.clear();
      unidades.clear();
      link.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
