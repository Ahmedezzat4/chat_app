import 'package:chat_app/Constans.dart';
import 'package:chat_app/helper/show_snack_bar.dart';
import 'package:chat_app/screens/Chat_Screen.dart';
import 'package:chat_app/screens/Regester_screen.dart';
import 'package:chat_app/widget/Custom_Buttom.dart';
import 'package:chat_app/widget/custom_textFild.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  static String id = 'LoginScreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? userName;

  String? password;

  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: KPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(
                  height: 50,
                ),
                Image.asset(
                  kLogo,
                  height: 100,
                ),
                SizedBox(
                  height: 16,
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Scolar Chat',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico',
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 50,
                ),
                Row(
                  children: [
                    Text(
                      'LOGIN',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                CustomTextFromfeild(
                  hintText: 'Email',
                  onChanged: (data) {
                    userName = data;
                  },
                ),
                const SizedBox(
                  height: 8,
                ),
                CustomTextFromfeild(
                  obscureText: true,
                  hintText: 'Password',
                  onChanged: (data) {
                    password = data;
                  },
                ),
                const SizedBox(
                  height: 24,
                ),
                CustomButtom(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {});
                      try {
                        await loginUser();
                        Navigator.pushNamed(context, ChatScreen.id,
                            arguments: userName);
                      } on FirebaseAuthException catch (ex) {
                        if (ex.code == 'wrong-password') {
                          showSnakBar(context,
                              'Wrong password provided for that user.');
                        } else if (ex.code == 'user-not-found') {
                          showSnakBar(context, 'No user found for that email.');
                        } else {
                          showSnakBar(context, 'there was an error');
                        }
                        isLoading = false;
                        setState(() {});
                      }
                    }
                  },
                  buttomText: 'LOGIN',
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "You don't have an account ?",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RegesterScreen.id);
                      },
                      child: const Text(
                        'Regester',
                        style: TextStyle(color: Color(0xffBFE4DD)),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> loginUser() async {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: userName!, password: password!);
  }
}
