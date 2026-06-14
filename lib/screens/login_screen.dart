import 'package:flutter/material.dart';
import 'package:flutter_application_6/providers/auth_provider.dart';
import 'package:flutter_application_6/screens/home_screen.dart';
import 'package:flutter_application_6/screens/signup_screen.dart';
import 'package:flutter_application_6/widgets/login_widget.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 252, 236, 255),
                borderRadius: BorderRadius.circular(150),
              ),
              child: Icon(Icons.person, size: 150),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LoginWidget(
                controller: email,
                lable: "Email",
                iconn: Icons.email,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LoginWidget(
                controller: password,
                lable: "Password",
                iconn: Icons.password,
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.login(email.text, password.text);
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
              child: Text("Login", style: TextStyle(color: Colors.deepOrange)),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Dont Have an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text("SignUp"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
