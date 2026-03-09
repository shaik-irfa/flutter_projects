import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // SIGNUP METHOD
  Future<String?> signup(String name, String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;

      // Save data to Firestore
      await _db.collection("users").doc(user!.uid).set({
        "name": name,
        "email": email,
        "createdAt": DateTime.now(),
      });

      return null; // success
    } catch (e) {
      return e.toString(); // error message
    }
  }

  // LOGIN METHOD
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // success
    } catch (e) {
      return e.toString(); // error message
    }
  }

  // OPTIONAL LOGOUT METHOD (for later)
  Future<void> logout() async {
    await _auth.signOut();
  }

  // GET CURRENT USER (useful later)
  User? get currentUser => _auth.currentUser;
}
