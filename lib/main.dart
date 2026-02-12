import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Base de données (email : mot de passe)
Map<String, String> usersDatabase = {
  "rood@gmail.com": "12345678",
  "jerry@gmail.com": "azerty123",
  "admin@gmail.com": "admin2026"
};

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// partie 1:SPLASH SCREEN


class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // temps avant de se connecter 
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.flutter_dash, size: 100, color: Color.fromARGB(255, 0, 102, 185)),
            SizedBox(height: 20),
            Text(
              "RJ Application",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

//partie 2: LOGIN PAGE

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  void login() {
    if (_formKey.currentState!.validate()) {

      String email = emailController.text;
      String password = passwordController.text;

      if (usersDatabase.containsKey(email) &&
          usersDatabase[email] == password) {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );

      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Email ou mot de passe incorrect")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Connexion")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              // EMAIL
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Entrez votre email";
                  }
                  if (!value.contains("@")) {
                    return "Email invalide";
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // mot de passe 
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: "Mot de passe"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Entrez votre mot de passe";
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: login,
                child: Text("Connexion"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
                child: Text("S'inscrire"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// partie 3 :REGISTER PAGE


class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  void register() {
    if (_formKey.currentState!.validate()) {

      String email = emailController.text;
      String password = passwordController.text;

      if (usersDatabase.containsKey(email)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Cet email existe déjà")),
        );
      } else {
        usersDatabase[email] = password;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Inscription réussie")),
        );

        Navigator.pop(context); // Retour à Login
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inscription")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              // EMAIL
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Entrez votre email";
                  }
                  if (!value.contains("@")) {
                    return "Email invalide";
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // mot de passe 
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: "Mot de passe"),
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return "Minimum 8 caractères";
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // konfime mot de passe 
              TextFormField(
                controller: confirmController,
                obscureText: true,
                decoration: InputDecoration(labelText: "Confirmer mot de passe"),
                validator: (value) {
                  if (value != passwordController.text) {
                    return "Les mots de passe ne correspondent pas";
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: register,
                child: Text("S'inscrire"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// partie 4: HOME PAGE


class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Text(
          "Bienvenue dans l'application de Rood-Jerry mpoko finn fo pou res yo banm on mwa anko itilizate",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
