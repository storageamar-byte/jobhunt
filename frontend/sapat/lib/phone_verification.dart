import 'package:flutter/material.dart';
import 'package:sapat/buttons/primary_button.dart';
import 'package:sapat/buttons/secondary_button.dart';
import 'package:sapat/buttons/input.dart';

class PhoneVerificationPage extends StatelessWidget {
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
                'Verifikasi Nomor',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 10),
              Text(
                'Kami telah mengirim sms pada nomor anda silahkan cek hp anda.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 50),
              AppFormTextField(
                label: 'OTP',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20),
              PrimaryButton(
                  text: "Lanjut",
                  onPressed: () => onPhoneVerification(context)),
              SizedBox(height: 20),
              Text(
                'Tidak menerima sms?',
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              BasicButton(text: 'Kirim Ulang', onPressed: () {}),
              Spacer(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void onPhoneVerification(context) {
    Navigator.pushNamed(context, '/basic_info');
  }

  void onRegisterPressed(context) {
    Navigator.pushNamed(context, '/register');
  }
}
