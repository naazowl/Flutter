import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: "92202075 - Form Input Lanjutan",
    home: BelajarForm(),
  ));
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BelajarFormState createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Siti Nazwa - Form Input"),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Field NIM
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan NIM Anda",
                  labelText: "NIM",
                  icon: Icon(Icons.key),
                ),
              ),
              // Field Nama Lengkap
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Nama Lengkap Anda",
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.people),
                ),
              ),
              // Field Tempat Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tempat Lahir Anda",
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              // Field Tanggal Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tanggal Lahir Anda",
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              // Field Alamat
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Alamat Anda",
                  labelText: "Alamat",
                  icon: Icon(Icons.room),
                ),
              ),
              // Tombol Submit
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Validate akan mengembalikan true jika form valid, atau false jika invalid
                    if (_formKey.currentState!.validate()) {
                      // Proses data
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}