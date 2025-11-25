import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Providers/UserProvider.dart';
import 'package:flutter_assesgment/Screens/LoginScreen.dart';
import 'package:flutter_assesgment/Widgets/CustomTextField.dart';

import 'package:provider/provider.dart';

class Signupscreen extends StatelessWidget {
  Signupscreen({super.key});
 final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
  final namecontroller = TextEditingController();
  final phonecontroller = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var obj = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text("Signup"), centerTitle: true),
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
              controller: namecontroller,
              Label: 'UserName',
              hint: '',
              isvaild: (value) {
                if (value == null || value.isEmpty) {
                  return "Invalid Data";
                }
                return null;
              },
              prefix: Icons.person,
              ispasw: false,
            ),
            SizedBox(height: 10),
             CustomTextfeild(
              controller: phonecontroller,
              Label: 'phone',
              hint: '',
              isvaild: (value) {
                if (value == null || value.isEmpty) {
                  return "Invalid Data";
                }
                return null;
              },
              prefix: Icons.phone,
              ispasw: false,
            ),
            SizedBox(height: 10),
            CustomTextfeild(
              controller: emailcontroller,
              Label: 'Email',
              hint: 'Admiin@gamil.com',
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
                if(value.length<6){
                    return "Must be more than 6";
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
                  await obj.SignUp(emailcontroller.text, passcontroller.text,namecontroller.text,phonecontroller.text);
                  if (obj.model?.statusCode == false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(obj.model?.message??"Error"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Logininscreen(),));
                  }
                  else{
                      ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(obj.model?.message??"Error"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text("Signup"),
            ),
            Row(
               mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Already have an account"),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Logininscreen(),));
                  },
                  child: Text("Login"))
              ],
            )
          ],
        ),
      ),
    );
  }
}