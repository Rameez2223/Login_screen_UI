// ignore: file_names
// ignore: file_names

import 'package:flutter/material.dart';
import 'package:login_screen/screen/playStore.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(
                image: AssetImage('assets/images/logo.jpg'),
                width: 70,
                height: 70,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Management',
                    style: TextStyle(fontSize: 16, fontFamily: 'Rubik-Medium'),
                  ),
                  Text('Box',
                      style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Rubik-Medium',
                          color: Color(0xFF037BFC)))
                ],
              )
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          const Text(
            'Log In',
            style: TextStyle(
              fontSize: 24,
              fontFamily: 'Rubik-Medium',
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            'Lorem ipsum dolor sit amet.Sed do eiusmod \n  tempor incididunt ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, fontFamily: 'Rubik-Regular'),
          ),
          const SizedBox(
            height: 40,
          ),
          Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  prefixIcon: const Icon(Icons.email),
                  enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFF037BFC)),
                      borderRadius: BorderRadius.circular(10)),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Color(0xFF037BFC), width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              )),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Password',
                prefixIcon: const Icon(Icons.lock_open),
                suffixIcon: const Icon(Icons.remove_red_eye),
                enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF037BFC)),
                    borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Color(0xFF037BFC), width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                Text(
                  'Forget Password',
                  style: TextStyle(
                      fontSize: 16, decoration: TextDecoration.underline),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 100,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: ((context) => const PlayStore())));
            },
            child: Container(
              width: 330,
              height: 50,
              decoration: BoxDecoration(
                  color: const Color(0xFF037BFC),
                  borderRadius: BorderRadius.circular(15)),
              alignment: Alignment.center,
              child: const Text(
                'LOG IN',
                style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Rubik-Regular',
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text("Don't have an account? "),
              Text(
                'Sign up',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF037BFC),
                    decoration: TextDecoration.underline),
              ),
            ],
          )
        ],
      )),
    );
  }
}
