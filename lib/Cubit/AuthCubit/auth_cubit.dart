import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../CommonFunctions/firebase_error_log.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<void> initialAuth() async {
    final user = _auth.currentUser;
    if (user != null) {
      emit(state.copyWith(
        userName: user.displayName,
        userEmail: user.email,
        photoUrl: user.photoURL,
      ));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        emit(state.copyWith(isLoading: false));
        return;
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      emit(AuthState(
        isLoading: false,
        userName: user?.displayName,
        userEmail: user?.email,
        photoUrl: user?.photoURL,
      ));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'signInWithGoogle');
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> signOut() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      emit(const AuthState(isLoading: false));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'signOut');
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}


