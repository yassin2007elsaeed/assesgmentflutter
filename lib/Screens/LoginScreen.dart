import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Providers/UserProvider.dart';
import 'package:flutter_assesgment/Screens/HomePage.dart';

import 'package:flutter_assesgment/Screens/SignUpScreen.dart';
import 'package:flutter_assesgment/Widgets/CustomTextField.dart';
import 'package:provider/provider.dart';

class Logininscreen extends StatelessWidget {
  Logininscreen({super.key});
  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var obj = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text("Login"), centerTitle: true),
      body: Form(
        key: formkey,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.person, size: 120, color: Colors.white),
              ),
            ),
            SizedBox(height: 25),
            CustomTextfeild(
              controller: emailcontroller,
              Label: 'Email',
              hint: 'Admin@gamil.com',
              isvaild: (value) {
                if (value == null || value.isEmpty) {
                  return "Invalid Data";
                }
                return null;
              },
              prefix: Icons.email,
              ispasw: false,
            ),
            SizedBox(height: 10),
            CustomTextfeild(
              controller: passcontroller,
              Label: 'Password',
              hint: '',
              isvaild: (value) {
                if (value == null || value.isEmpty) {
                  return "Invalid Data";
                }
                return null;
              },
              prefix: Icons.password,
              ispasw: true,
            ),
              SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  
                  await obj.Login(emailcontroller.text, passcontroller.text);
                  final r =obj.model?.statusCode;
                  final mess = obj.model?.message?? " error";
                 
                  if (r == false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(mess),
                        backgroundColor: Colors.green,
                      ),
                    );
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Booksstore(),));
                  }
                  else{
                      ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(mess),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
            Row(
               mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Dont have an account"),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Signupscreen(),));
                  },
                  child: Text("Register"))
              ],
            )
          ],
        ),
      ),
    );
  }
}
