import 'package:flutter/material.dart';
import 'package:sapat/buttons/primary_button.dart';
import 'package:sapat/buttons/secondary_button.dart';
import 'package:sapat/buttons/input.dart';

class LoginPage extends StatelessWidget {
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
                'Masuk',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 10),
              Text(
                'Masuk untuk mulai mencari pekerjaan',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 50),
              AppFormTextField(
                label: 'Nomor HP',
                controller: TextEditingController(),
                prefixText: '+62 - ',
              ),
              SizedBox(height: 20),
              PrimaryButton(
                  text: "Masuk", onPressed: () => onLoginPressed(context)),
              SizedBox(height: 20),
              BasicButton(text: 'Lanjutkan Dengan Google', onPressed: () {}),
              SizedBox(height: 10),
              BasicButton(text: 'Lanjutkan Dengan Apple', onPressed: () {}),
              SizedBox(height: 10),
              SecondaryButton(
                  text: 'Daftar', onPressed: () => onRegisterPressed(context)),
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

  void onLoginPressed(context) {
    Navigator.pushNamed(context, '/home');
  }

  void onRegisterPressed(context) {
    Navigator.pushNamed(context, '/register');
  }
}
