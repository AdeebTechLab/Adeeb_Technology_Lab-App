import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    serverClientId: '920057381681-4332upcpf24n3ni2ogs6792ngv7lm20i.apps.googleusercontent.com',
  );
  final UserService _userService = UserService();

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential?> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    if (userCredential.user != null) {
      if (userCredential.user!.displayName == null) {
        await userCredential.user!.updateDisplayName(googleUser.displayName);
      }
      await _userService.saveUserData(
        displayName: userCredential.user!.displayName ?? googleUser.displayName ?? '',
        email: userCredential.user!.email ?? '',
        photoURL: userCredential.user!.photoURL,
      );
    }
    return userCredential;
  }

  Future<UserCredential?> signUpWithEmail(String email, String password, {String? displayName}) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (credential.user != null) {
      if (displayName != null && displayName.isNotEmpty) {
        await credential.user!.updateDisplayName(displayName);
      }
      await _userService.saveUserData(
        displayName: displayName ?? '',
        email: email,
      );
    }
    return credential;
  }

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (credential.user != null) {
      await _userService.saveUserData(
        displayName: credential.user!.displayName ?? '',
        email: email,
      );
    }
    return credential;
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
    await _auth.signOut();
  }
}
