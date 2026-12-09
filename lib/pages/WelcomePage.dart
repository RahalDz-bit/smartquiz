import 'package:flutter/material.dart';
import 'package:smartquiz/Models/startButton.dart';
import 'package:smartquiz/theme.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final usernameController = TextEditingController();
  final doeController = TextEditingController();
  String selectedAvatar = "assets/avatars/avatar1.jpg";

final List<String> avatars = [
  "assets/avatars/avatar1.jpg",
  "assets/avatars/avatar2.jpg",
  "assets/avatars/avatar3.jpg",
  "assets/avatars/avatar4.jpg",
  "assets/avatars/avatar5.jpg",
];  

  @override
  void dispose() {
    usernameController.dispose();
    doeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Spacer(),
              const Icon(
                Icons.psychology,
                size: 100,
                color: Color.fromARGB(255, 34, 172, 165),
              ),
              const SizedBox(height: 8),
              const Text(
                "Welcome",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),

              // Username
              TextFormField(
                controller: usernameController,
                maxLength: 8,

                cursorColor: const Color.fromARGB(255, 34, 172, 165),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Username can't be empty";
                  }

                  return null;
                },
                decoration: InputDecoration(
                  counterText: "",
                  labelText: "Username",
                  floatingLabelStyle: const TextStyle(
                    color: Color.fromARGB(255, 34, 172, 165),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 34, 172, 165),
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.red, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Date of birth
              TextFormField(
                controller: doeController,
                readOnly: true,
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime(2000),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    doeController.text =
                        "${picked.day.toString().padLeft(2, '0')}/"
                        "${picked.month.toString().padLeft(2, '0')}/"
                        "${picked.year}";
                  }
                },
                decoration: InputDecoration(
                  labelText: "Date of Enroll",
                  floatingLabelStyle: const TextStyle(
                    color: Color.fromARGB(255, 34, 172, 165),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 34, 172, 165),
                      width: 2,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 80),

              CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage(selectedAvatar),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final path in avatars)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedAvatar = path;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: path == selectedAvatar
                                ? const Color.fromARGB(255, 34, 172, 165)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 24,
                          backgroundImage: AssetImage(path),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 30),

              StartButton(usernameController, doeController,selectedAvatar, context ),

              Spacer(),

             
              Text("@By Rahal",style: TextStyle(fontSize: 10, color: Colors.grey[400]),)
            ],

          ),
        ),
      ),
    );
  }
}
