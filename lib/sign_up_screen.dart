import 'package:evently/firebase/firebase_functions.dart';
import 'package:evently/login_screen.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => SignUpScreenState();
}

class SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool isPasswordHidden = true;
  final TextEditingController name = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final TextEditingController nid = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('images/logo.png', height: 200, fit: BoxFit.cover),
                Text(
                  'Create your account',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                SizedBox(height: 24),
                TextFormField(
                  controller: name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your name';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 2,
                      ),
                    ),
                    prefixIcon: Icon(Icons.person, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelText: 'enter your name',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.none,
                ),
                SizedBox(height: 24),
                TextFormField(
                  controller: email,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your email';
                    }

                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(value);

                    if (!emailValid) {
                      return 'please enter a valid email';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 2,
                      ),
                    ),
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelText: 'enter your email',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.none,
                ),
                SizedBox(height: 24),
                SizedBox(height: 24),
                TextFormField(
                  controller: nid,
                  keyboardType: TextInputType.number,
                  style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 2,
                      ),
                    ),
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelText: 'enter your nId',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.none,
                ),
                SizedBox(height: 24),
                TextFormField(
                  controller: password,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your password';
                    }
                    return null;
                  //   if (!RegExp(
                  //     r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$',
                  //   ).hasMatch(value)) {
                  //     return 'password must contain letters and numbers';
                  //   }
                  //   return null;
                  },
                  keyboardType: TextInputType.visiblePassword,
                  style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                    ),
                    prefixIcon: Icon(Icons.password, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelText: 'enter your password',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.none,
                  obscureText: isPasswordHidden,
                ),
                SizedBox(height: 24),
                TextFormField(
                  controller: confirmPassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter your password again';
                    }
                    if (value != password.text) {
                      return 'paswords do not match';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.visiblePassword,
                  style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color.fromRGBO(14, 58, 153, 1),
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                    ),
                    prefixIcon: Icon(Icons.password, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelText: 'Confirm your password',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),

                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.none,
                  obscureText: isPasswordHidden,
                ),
                SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(14, 58, 153, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      if (!formKey.currentState!.validate()) {
                        return;
                      }
                      FirebaseFunctions.createUser(
                        email.text,
                        password.text,
                        name.text,
                        nid.text,
                        onSuccess: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return LoginScreen();
                              },
                            ),
                          );
                        },
                        onError: (message) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                message,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginScreen();
                            },
                          ),
                        );
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: Color.fromRGBO(14, 58, 153, 1),
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Text(
                  'Or',
                  style: TextStyle(
                    color: Color.fromRGBO(14, 58, 153, 1),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'images/google.png',
                            height: 24,
                            width: 24,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Signup with Google',
                            style: TextStyle(
                              color: Color.fromRGBO(14, 58, 153, 1),
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
