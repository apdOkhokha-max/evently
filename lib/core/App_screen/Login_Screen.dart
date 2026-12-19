import 'package:evently/core/App_screen/All_screens.dart';
import 'package:evently/core/color/App_colors.dart';
import 'package:evently/core/util/Custom_text.dart';
import 'package:evently/core/util/Dialog_util.dart';
import 'package:evently/core/util/My_User.dart';
import 'package:evently/core/util/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/photos/App_photos.dart';
import 'package:evently/providers/App_%20Theme.dart';
import 'package:evently/providers/App_Language.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
   var emilController=TextEditingController(text: '');

   var paswordController=TextEditingController(text: '');

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguagePro>(context);
    var themeProvider = Provider.of<AppThemePro>(context);
    final bool isDark = themeProvider.appTheme == ThemeMode.dark;
    return Scaffold(
      body: SafeArea(child:
      Form(
        key:formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(isDark?AppPhotos.DarkSmallStart:AppPhotos.SmallStart),
              SizedBox(height: 20,),
              Text(AppLocalizations.of(context)!.login_to_your_account,
              style: TextStyle(
                color: isDark?AppColors.InLine:AppColors.DarkBlue,
                fontWeight: FontWeight.w600,
                 fontSize: 24
              ),
              ),
              SizedBox(height: 25,),
              CustomText(
                filled: true,
                fillColor:  isDark?AppColors.InDarkLine:AppColors.InLine,
                hintText: AppLocalizations.of(context)!.enter_your_email,
              hintstyle: TextStyle(
                fontSize: 14,
                fontWeight:FontWeight.w400,
                color:  isDark?AppColors.Darkhint:AppColors.hint,
              ),
                borderColor: isDark?AppColors.OutDarkLine:AppColors.OutLine,
                prefixIcon: Icon(Icons.email_outlined,
                color:AppColors.InIcon),
                style: TextStyle(
                  color: isDark?AppColors.InLine:AppColors.Black,
                  fontWeight: FontWeight.bold
                ),
                keyboardtype: TextInputType.emailAddress,
                controller:emilController ,
                Validator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return "Please enter Email";
                  }
                    bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(text);
                  if(!emailValid){
                    return "Please enter a valid Email.";

                  }
                  return null;
                }
              ),
              SizedBox(height: 20,),
              CustomText(
                filled: true,
                fillColor:  isDark?AppColors.InDarkLine:AppColors.InLine,
                hintText: AppLocalizations.of(context)!.enter_your_password,
                hintstyle: TextStyle(
                  fontSize: 14,
                  fontWeight:FontWeight.w400,
                  color:  isDark?AppColors.Darkhint:AppColors.hint,
                ),
                borderColor: isDark?AppColors.OutDarkLine:AppColors.OutLine,
                prefixIcon: Icon(Icons.lock_outline_rounded,
                    color:AppColors.InIcon),
               suffixIcon: Icon(Icons.visibility_off_outlined,
                    color:AppColors.InIcon),
                style: TextStyle(
                    color: isDark?AppColors.InLine:AppColors.Black,
                    fontWeight: FontWeight.bold
                ),
                obsceretext: true,
                keyboardtype: TextInputType.number,
                controller:paswordController ,
                Validator: (text){
                  if(text == null || text.trim().isEmpty){
                    return "Please enter Password.";
                  }
                  if(text.length <6){
                    return "Password should be at least 6 chars.";
                  }
                  return null;
                },


              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  Spacer(),
                TextButton(onPressed: (){
                  Navigator.of(context).pushNamed(AllScreens.Forget);
                },
                    child:Text(
                      AppLocalizations.of(context)!.forget_password
                    ,style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,

                    ) ,),
                )
                ],
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 24,
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        login();
                        //Navigator.pushReplacementNamed(context, AllScreens.Taps);
                      }
                    },
                    child: Text(AppLocalizations.of(context)!.login,
                      style: TextStyle(
                         fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.InLine
                      ),

                    ),
                  ),
                ),
              ),
              SizedBox(height:70,),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppLocalizations.of(context)!.dont_have_an_account,
                    style: TextStyle(
                      color:  isDark ? AppColors.Darkhint : AppColors.hint,
                      fontSize: 14,
                       fontWeight: FontWeight.w400
                    ),
                  ),
                  TextButton(onPressed: (){
                    Navigator.of(context).pushNamed(AllScreens.Register);
                  },
                    child:Text(
                      AppLocalizations.of(context)!.signup
                      ,style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationColor: isDark ? AppColors.LightBlue : AppColors.DarkBlue,

                    ) ,),
                  )

                ],
              ),
              SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                      thickness: 1,
                      endIndent: 12,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.or,
                    style: TextStyle(
                      color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                      thickness: 1,
                      indent: 12,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25,),
              Positioned(
                left: 16,
                right: 16,
                bottom: 24,
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  isDark ? AppColors.InDarkLine : AppColors.OutLine,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: isDark ? AppColors.OutDarkLine : AppColors.OutLine,
                          width: 1,
                        ),
                      ),
                    ),
                    onPressed: signInWithGoogle,
                    child: Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppPhotos.google),
                        SizedBox(width: 10,),
                        Text(AppLocalizations.of(context)!.login_with_google,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            color: isDark ? AppColors.LightBlue : AppColors.DarkBlue,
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
      ))
    );
  }

  void login()async{
    if(formKey.currentState?.validate()==true){
      //todo:showloding
      DialogUtil.showloading(context: context,loading: 'loading');
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emilController.text,
            password: paswordController.text
        );
        var uesr=await FirebaseUtils.getUesrFromFireStor(credential.user?.uid??'');
        if (uesr == null) {
          DialogUtil.hideloding(context: context);
          DialogUtil.showMessage(
            context: context,
            message: 'User data not found',
            title: 'Error',
            posActionName: 'Ok',
          );
          return;
        }

        var userprovider = Provider.of<UserProvider>(context,listen: false);
        userprovider.updateUser(uesr);
        DialogUtil.hideloding(context: context);
        DialogUtil.showMessage(context: context,
            message:'loding Success',
        title: 'Success',
        posActionName: 'Ok',
          onPosActoin: () {
            Navigator.pushReplacementNamed(context, AllScreens.Taps);
          },
        );
        //print('id${credential.user?.uid}');
      } on FirebaseAuthException catch (e) {
        DialogUtil.hideloding(context: context);
        if (e.code == 'user-not-found') {
          DialogUtil.showMessage(
            context: context,
            message: 'No user found for that email.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else if (e.code == 'wrong-password') {
          DialogUtil.showMessage(
            context: context,
            message: 'Wrong password provided for that user.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else if (e.code == 'invalid-credential') {
          DialogUtil.showMessage(
            context: context,
            message: 'Email or password is incorrect.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else {
          DialogUtil.showMessage(
            context: context,
            message: 'Error: ${e.code}',
            title: 'Error',
            posActionName: 'Ok',
          );
        }
      }
    }

  }
   Future<void> signInWithGoogle() async {
     try {
       final googleUser = await GoogleSignIn().signIn();
       if (googleUser == null) return;

       final googleAuth = await googleUser.authentication;

       final credential = GoogleAuthProvider.credential(
         accessToken: googleAuth.accessToken,
         idToken: googleAuth.idToken,
       );

       final userCredential =
       await FirebaseAuth.instance.signInWithCredential(credential);

       final firebaseUser = userCredential.user!;

       MyUser? myUser =
       await FirebaseUtils.getUesrFromFireStor(firebaseUser.uid);

       if (myUser == null) {
         myUser = MyUser(
           id: firebaseUser.uid,
           name: firebaseUser.displayName ??
               firebaseUser.email?.split('@').first ??
               'User',
           email: firebaseUser.email ?? '',
         );

         await FirebaseUtils.addUserInFireStor(myUser);
       }

       if (!mounted) return;

       Provider.of<UserProvider>(context, listen: false).updateUser(myUser);

       Navigator.pushReplacementNamed(context, AllScreens.Taps);
     } catch (e) {
       if (!mounted) return;

       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text('Google Sign-In Error: $e')),
       );
     }
   }
}
