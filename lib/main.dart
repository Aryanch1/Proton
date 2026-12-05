
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:proton/signup.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_svg/svg.dart';
import 'forgotpass.dart';
import 'loadingdialogue.dart';






Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb)
  {
    await Firebase.initializeApp(options: const FirebaseOptions(
        apiKey: "AIzaSyDtslhfLdv8mj9SSAFzmFOxA6L4Nlpglk4",
        appId: "1:773717459757:web:54afab1d5430469d8c89a4",
        messagingSenderId: "773717459757",
        projectId: "proton17092000"));
  } else {
    await Firebase.initializeApp();
  }
  // Allow every orientation so the layout can respond to landscape,
  // portrait and split screen instead of being locked to portrait.
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const MaterialApp(home: Loginpage()));
}

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  LoginpageState createState() => LoginpageState();

}



class LoginpageState extends State<Loginpage> {
  RegExp passValid = RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");
  bool validatePassword(String pass){
    String password = pass.trim();
    if(passValid.hasMatch(password)){
      return true;
    }else{
      return false;
    }
  }
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String errorMessage = '';
  final firestore = FirebaseFirestore.instance;
  get data => null;


  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final bool shouldPop = await _onBackButtonPressed(context);
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: KeyboardDismisser( gestures: const [
        GestureType.onVerticalDragDown,
        GestureType.onTap,
      ],
        child: Scaffold(resizeToAvoidBottomInset: true, body: Stack(children: [
          // Full bleed vibrant background on every screen size.
          const Positioned.fill(
            child: Image(image: AssetImage('Assets/Images/b2.jpg'), fit: BoxFit.cover),
          ),
          SafeArea(
            // The whole screen always fits with no scrolling: the layout
            // below is driven by the available height.
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Height driven layout, no scrolling anywhere: on short
                // screens (landscape, split screen, keyboard open) every
                // size shrinks, and in landscape the card and the round
                // action button sit side by side, so the whole screen
                // always fits with nothing cut off.
                final double availH = constraints.maxHeight;
                final double availW = constraints.maxWidth;
                final bool sideBySide = availW > availH;
                final bool compact = availH < 560;
                final double fieldH = availH < 420 ? 46 : (compact ? 54 : 72);
                final double cardPad = availH < 420 ? 10 : (compact ? 14 : 20);
                final double titleSize = availH < 420 ? 22 : (compact ? 25 : 35);
                final double gapAction = availH < 420 ? 10 : (compact ? 14 : 30);
                final double circleD = availH < 420 ? 50 : (compact ? 60 : 90);
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Flex(
                      direction: sideBySide ? Axis.horizontal : Axis.vertical,
                      mainAxisSize: sideBySide ? MainAxisSize.max : MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          fit: FlexFit.loose,
                          // Cap the form width on tablets and wide screens.
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 460),
                            child: Container(decoration: BoxDecoration(color: Colors.white38, borderRadius: BorderRadius.circular(20.r)),
                              child: Padding(padding: EdgeInsets.all(cardPad),
                                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Login', style: TextStyle(fontFamily: 'SF compact', fontSize: titleSize, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 1)),
                                  SizedBox(height: compact ? 8 : 12),
                                  Form( key: _formKey,
                                    child: Column(children: <Widget>[
                                      SizedBox(height: fieldH,
                                        child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration('Email' ,'Enter your Email',), controller: _emailController, autofillHints: const [AutofillHints.email],
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return "Please Enter your Email Address";
                                            }
                                            if(!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]").hasMatch(value)) {
                                              return "Invalid Email format";
                                            }
                                            else {
                                              return null;
                                            }
                                          }, textInputAction: TextInputAction.next, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact'),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      SizedBox(height: fieldH,
                                        child: TextFormField( obscureText: true, cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration('Password', 'Enter Password',), controller: _passwordController,
                                          validator: (value){
                                            if(value!.isEmpty){
                                              return "Please Enter your Password";
                                            }else{
                                              //call function to check password
                                              bool result = validatePassword(value);
                                              if(result){
                                                // create account event
                                                return null;
                                              }else{
                                                return "Password should be Standard";
                                              }
                                            }
                                          } , textInputAction: TextInputAction.done, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact'),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Center(
                                          child: Text(errorMessage, style: const TextStyle(color: Colors.red),),
                                        ),
                                      ),
                                    ],),
                                  ),
                                  SizedBox(height: compact ? 2 : 4),
                                  Align(alignment: Alignment.centerRight,
                                    child: ElevatedButton(onPressed: () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Forpass()));},
                                      style: ButtonStyle(shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                                      child: FittedBox(child: AutoSizeText('Fp', style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: 14, fontWeight: FontWeight.bold),)),),
                                  ),
                                  SizedBox(height: compact ? 10 : 16),
                                  SizedBox( height: compact ? 42 : 48, width: double.infinity,
                                    child: ElevatedButton(onPressed: ()
                                    {
                                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Signup()));},
                                      style: ButtonStyle(shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(17.r))), backgroundColor: WidgetStateProperty.all<Color>(
                                        Colors.blue, // Change this color to the desired color
                                      ),),
                                      child: Text('Create an account', style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: compact ? 17 : 20),),)),
                                ],
                                ),
                              ),))),
                            SizedBox(height: gapAction, width: gapAction),
                            SizedBox(height: circleD, width: circleD,
                              child: ElevatedButton(onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  try {
                                    firestore.collection("LI users").add({

                                      "Email" : _emailController.text,
                                      "Password" : _passwordController.text,
                                    });
                                    await FirebaseAuth.instance.signInWithEmailAndPassword(
                                        email: _emailController.text,
                                        password: _passwordController.text).
                                    then((value) {
                                      if (!context.mounted) return;
                                      showDialog(
                                          context: context,
                                          builder: (context){
                                            return const Loadingdialogue();
                                          });
                                    });
                                    errorMessage = '';
                                  } on FirebaseAuthException catch (error)
                                  {
                                    if (!context.mounted) return;

                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Stack(clipBehavior: Clip.none,
                                      children: [ Container(padding: const EdgeInsets.all(16),height: 90.h,decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.all(Radius.circular(20.r)),),
                                          child: Row( children: [ SizedBox(width: 48.w,),Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [ Text("Oh snap!",style: TextStyle(fontFamily: 'SF compact',fontSize: 18.sp,color: Colors.white),),
                                              Text(error.message!,style: TextStyle(fontFamily: 'SF compact',fontSize: 14.sp,color: Colors.white),maxLines: 2,overflow: TextOverflow.ellipsis,),],)),
                                          ],
                                          )),
                                        Positioned(bottom: 0,child: ClipRRect( borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.r)),child: SvgPicture.asset("Assets/Images/bubbles.svg",height: 48.h,width: 40.w,colorFilter: const ColorFilter.mode(Color(0xFF801336), BlendMode.srcIn),))),
                                        Positioned(top: -10,left: 0,child: Stack(alignment: Alignment.center,
                                          children: [
                                            SvgPicture.asset("Assets/Images/fail.svg",height: 40.h,),
                                            Positioned(top: 10,child: SvgPicture.asset("Assets/Images/close.svg",height: 16.h,))
                                          ],
                                        )),

                                      ],
                                    ),behavior: SnackBarBehavior.floating,backgroundColor: Colors.transparent,elevation: 0,));


                                  }
                                  setState(() {});
                                }

                              },

                                style: ButtonStyle(padding: WidgetStateProperty.all(EdgeInsets.zero), shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(200.r))),backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),



                                      child: Center(
                                        child: FittedBox(
                                          child: Text('Li', style: TextStyle(fontFamily: 'SF compact',
                                            fontSize: compact ? 30 : 50,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white70,
                                            ),),
                                        ),
                                      ),






                              ),
                            ),
                      ],),
                    ),
                  );
                },
            ),
          ),


        ],),
        ),
      ),
    );
  }


}




Future<bool> _onBackButtonPressed(BuildContext context) async {
  bool? exitApp = await showDialog(
      context: context,
      builder: (BuildContext context){
        return AlertDialog(backgroundColor: Colors.black  ,
          title: const Text("Hey 😥",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontFamily: 'SF compact')),
          content: const Text("Can i wait for your Presence?",style: TextStyle(color: Colors.white,fontFamily: 'SF compact'),),
          actions: <Widget> [
            TextButton(onPressed: () {
              Navigator.of(context).pop(false);
            },
              child: const Text("No",style: TextStyle(fontSize: 20.0,color: Colors.blue,fontFamily: 'SF compact'),),
            ) ,
            TextButton(onPressed: () {
              Navigator.of(context).pop(true);
            },
              child: const Text("Yes",style: TextStyle(fontSize: 15.0,color: Colors.blue,fontFamily: 'SF compact')),
            )
          ],
        );

      }
  );
  return exitApp ?? false;
}









class ShapeOfBox {
  get labelStyle => TextStyle(fontSize: 15,fontFamily: 'SF compact',);

  get hintStyle => TextStyle(fontSize: 15,fontFamily: 'SF compact',);






  InputDecoration textInputDecoration([String lableText = "", String hintText = "" ,]) {


    return InputDecoration(
      hintStyle: hintStyle,
      labelStyle: labelStyle,
      labelText: lableText,
      errorStyle: TextStyle(fontSize: 12,color: Colors.red,fontFamily: 'SF compact',),

      hintText: hintText,
      fillColor: Colors.transparent,
      filled: true,
      contentPadding: const EdgeInsets.fromLTRB(20, 10, 20, 5),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r), borderSide: BorderSide(color: Colors.grey,width: 2,),),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r), borderSide: BorderSide(color: Colors.grey.shade200,width: 2)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r),borderSide:  BorderSide(color: Colors.red,width: 2),),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r),borderSide:  BorderSide(color: Colors.red, width: 2),),


    );
  }
}






