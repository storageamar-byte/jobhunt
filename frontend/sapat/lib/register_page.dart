import 'package:flutter/material.dart';
import 'package:sapat/buttons/input.dart';
import 'package:sapat/buttons/primary_button.dart';
import 'package:sapat/buttons/secondary_button.dart';
import 'package:sapat/login.dart';

class RegisterPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              Text(
                'Daftar',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 10),
              Text(
                'Tunggu apalagi? banyak pekerjaan yang menunggumu. Daftar sekarang dan jangan sampai ketinggalan.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 50),
              AppFormTextField(
                  label: 'Nomor HP',
                  controller: TextEditingController(),
                  prefixText: '+62 - '),
              SizedBox(height: 20),
              PrimaryButton(
                  text: 'Daftar Sekarang',
                  onPressed: () =>
                      {Navigator.pushNamed(context, '/phone_verification')}),
              SizedBox(height: 20),
              SecondaryButton(
                  text: 'Masuk ke akun yang sudah ada',
                  onPressed: () => {onLoginPressed(context)}),
              SizedBox(height: 40),
              Text(
                'Dengan Membuat Akun SAPAT kamu telah menerima syarat dan ketentuan yang berlaku pada aplikasi ini.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.left,
              ),
              Spacer(),
              Text(
                'Dengan Membuat Akun SAPAT kamu telah menerima syarat dan ketentuan yang berlaku pada aplikasi ini.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void onLoginPressed(BuildContext context) {
    Navigator.pushNamed(context, '/login');
  }
}
