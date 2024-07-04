import 'package:flutter/material.dart';
import 'package:sapat/buttons/input.dart';
import 'package:sapat/buttons/primary_button.dart';

class AddressPage extends StatefulWidget {
  @override
  _AddressPageState createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _middleNameController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _middleNameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.toLocal()}".split(' ')[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Alamat'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              SizedBox(height: 20),
              Text(
                'Pengisian Alamat',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 10),
              Text(
                'Harap isi alamat sesuai Kartu Tanda Pengenal. karena akan dilakukan verifikasi data.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 20),
              AppFormTextField(
                label: 'Provinsi',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              AppFormTextField(
                label: 'Kota',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              AppFormTextField(
                label: 'Kecamatan',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              AppFormTextField(
                label: 'Kecamatan',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              AppFormTextField(
                label: 'Kode Pos',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              PrimaryButton(
                  text: "Lanjut verifikasi KTP",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushNamed(context, '/ktp');
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
