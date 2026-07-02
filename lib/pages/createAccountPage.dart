import 'package:flutter/material.dart';
import 'package:my_app/pages/bottomNavBar.dart';
import 'package:my_app/pages/homepage.dart';


class Createaccountpage extends StatefulWidget {
  const Createaccountpage({super.key});

  @override
  State<Createaccountpage> createState() => _CreateaccountpageState();
}

TextEditingController usernameController =TextEditingController();
TextEditingController emailController =TextEditingController();
TextEditingController passwordController =TextEditingController();

class _CreateaccountpageState extends State<Createaccountpage> {
  @override
  Widget build(BuildContext context) {

    RegExp emailExp =RegExp(
      r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
    );

    void validation(){
      String username =usernameController.text.trim();
      String email =emailController.text.trim();
      String password =passwordController.text.trim();

      setState(() {
        if(username.isEmpty || email.isEmpty || password.isEmpty){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Field Cannot be empty"))
          );
        }
        else if(password.length <4){
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Password is too short"))
          );
        }
        else if(!emailExp.hasMatch(email)){
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Email is invalid"))
          );
        }
        else{
          Navigator.push(context,
              MaterialPageRoute(builder: (context)=>Bottomnavbar()));
        }
      });
    }

    return Scaffold(
      body:SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text("Create Your Account Now!",
                    style: TextStyle(color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 10,),

                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Enter username"
                      ),
                    ),

                    const SizedBox( height: 15),

                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Enter email"
                      ),
                    ),

                    const SizedBox( height: 15),

                    TextField(
                      controller: passwordController,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Enter password"
                      ),
                    ),

                    const SizedBox(height: 15,),

                    SizedBox(
                      height: 45,
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20)
                            )
                        ),
                          onPressed: (){
                          validation();
                          },
                          child: Text("Create Account",
                            style:TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold
                            ) ,)),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
