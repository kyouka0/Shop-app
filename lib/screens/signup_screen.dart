import 'package:flutter/material.dart';
import 'package:flutter_application_6/providers/auth_provider.dart';
import 'package:flutter_application_6/screens/home_screen.dart';
import 'package:flutter_application_6/screens/login_screen.dart';
import 'package:flutter_application_6/widgets/login_widget.dart';

class SignupScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = AuthProvider();
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page ", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),

      body: Form(
        key: formkey,
        child: Column(
          children: [
            LoginWidget(controller: name, lable: "Name", iconn: Icons.person),
            LoginWidget(controller: email, lable: "Email", iconn: Icons.email),
            LoginWidget(
              controller: password,
              lable: "Password",
              iconn: Icons.password,
            ),

            LoginWidget(
              controller: phone,
              lable: "PhoneNumber",
              iconn: Icons.phone,
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.signup(
                    email.text,
                    password.text,
                    name.text,
                    phone.text,
                  );
                  if (provider.model?.statusCode == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        content: Text(
                          provider.model!.message,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,
                        content: Text(
                          provider.model!.message,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }
                }
              },
              child: Text("SignUp", style: TextStyle(color: Colors.deepOrange)),
            ),

            Row(
              children: [
                Text("Have an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
