import 'package:chat_app/Constans.dart';
import 'package:chat_app/helper/show_snack_bar.dart';
import 'package:chat_app/screens/Chat_Screen.dart';
import 'package:chat_app/widget/Custom_Buttom.dart';
import 'package:chat_app/widget/custom_textFild.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegesterScreen extends StatefulWidget {
  static String id = 'RegesterScreen';

  RegesterScreen({super.key});

  @override
  State<RegesterScreen> createState() => _RegesterScreenState();
}

class _RegesterScreenState extends State<RegesterScreen> {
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
                const SizedBox(
                  height: 50,
                ),
                Image.asset(
                  kLogo,
                  height: 100,
                ),
                const SizedBox(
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
                const SizedBox(
                  height: 50,
                ),
                const Row(
                  children: [
                    Text(
                      'Resester',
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
                  onChanged: (data) {
                    userName = data;
                  },
                  hintText: 'Email',
                ),
                const SizedBox(
                  height: 8,
                ),
                CustomTextFromfeild(
                    obscureText: true,
                    onChanged: (data) {
                      password = data;
                    },
                    hintText: 'Password'),
                const SizedBox(
                  height: 24,
                ),
                CustomButtom(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {});
                      try {
                        await regesterUser();
                        Navigator.pushNamed(context, ChatScreen.id,
                            arguments: userName);
                      } on FirebaseAuthException catch (ex) {
                        if (ex.code == 'weak-password') {
                          showSnakBar(context, 'weak passowrd');
                        } else if (ex.code == 'email-already-in-use') {
                          showSnakBar(context, 'email already exists');
                        } else {
                          showSnakBar(context, 'there was an error');
                        }
                        isLoading = false;
                        setState(() {});
                      }
                    }
                  },
                  buttomText: 'REGESTER',
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      " arredy have an account ?",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Login',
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

  Future<void> regesterUser() async {
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: userName!, password: password!);
  }
}
