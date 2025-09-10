import 'package:appwrite/appwrite.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_app/config/appwrite.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();

  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cpasswordController = TextEditingController();
  bool isObcurePass = true;
  bool isLoading = false;
  final storage = FlutterSecureStorage();
  final formKey = GlobalKey<FormState>();

  Future SignUp() async {
    try {
      setState(() {
        isLoading = true;
      });
      var user = await AppwriteConfig.acoount.create(
        userId: ID.unique(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      await storage.write(key: "userId", value: user.$id);
      await AppwriteConfig.tablesDB.createRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.userCollection,
        rowId: user.$id,
        data: {
          "firstName": firstnameController.text.trim(),
          "lastName": lastnameController.text,
          "email": emailController.text,
        },
      );
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Register Successfully"),

          backgroundColor: Colors.green,
        ),
      );
    } on AppwriteException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${e.message}"), backgroundColor: Colors.green),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontSize: 25)),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child:
            isLoading
                ? Center(child: CircularProgressIndicator())
                : Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(height: 100, color: Colors.transparent),
                        Text(
                          "Welcome To eARbOOK",
                          style: TextStyle(
                            fontSize: 40,
                            fontFamily: "Kreon",
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Sign Up To Explore More Than 5,000 eBooks",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  fontFamily: "Kreon",
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                "Let's Create Your Account",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              // SizedBox(height: 50, width: 50),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: firstnameController,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Name is required";
                                        } else if (value.length < 3) {
                                        } else {
                                          return null;
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter Your First Name",
                                        labelText: "First Name",
                                        prefixIcon: Icon(Icons.person),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 10, width: 10),
                                  Expanded(
                                    child: TextFormField(
                                      controller: lastnameController,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Last Name is required";
                                        } else if (value.length < 3) {
                                        } else {
                                          return null;
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter Your Last Name",
                                        labelText: "Last Name",
                                        prefixIcon: Icon(Icons.person),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10, width: 10),
                              TextFormField(
                                controller: emailController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Email is required";
                                  } else if (value.length < 6) {
                                    return "Enter valid email";
                                  } else {
                                    return null;
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter Your Email",
                                  labelText: "Email",
                                  prefixIcon: Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10, width: 10),
                              TextFormField(
                                controller: usernameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Username is required";
                                  } else if (value.length < 6) {
                                    return "Enter valid  Username";
                                  } else {
                                    return null;
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter Your Userame",
                                  labelText: "Username",
                                  prefixIcon: Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10, width: 10),
                              TextFormField(
                                controller: passwordController,
                                obscureText: isObcurePass,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Password is required";
                                  } else if (value.length < 6) {
                                    return "Enter validpassword";
                                  } else {
                                    return null;
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter Password",
                                  labelText: "Password",
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isObcurePass = !isObcurePass;
                                      });
                                    },
                                    child: Icon(
                                      isObcurePass
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10, width: 10),
                              TextFormField(
                                controller: cpasswordController,
                                obscureText: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Password is required";
                                  } else if (value.length < 6) {
                                    return "Confirm Password";
                                  } else {
                                    return null;
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter Password",
                                  labelText: "Confirm Password",
                                  prefixIcon: Icon(Icons.visibility),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),

                              SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: SignUp,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    minimumSize: Size(50, 50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                  ),
                                  child: Text("Sign up"),
                                ),
                              ),
                            ],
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
