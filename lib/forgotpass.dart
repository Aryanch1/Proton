import 'package:auto_size_text/auto_size_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'main.dart';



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
  runApp(const MaterialApp(home: Forpass()));
}


class Forpass extends StatefulWidget{
  const Forpass({super.key});


  @override
  State<StatefulWidget> createState() {
    return ForpassState();
  }
}

class ForpassState extends State<Forpass>{
  RegExp passValid = RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");
  bool validatePassword(String pass){
    String password = pass.trim();
    if(passValid.hasMatch(password)){
      return true;
    }else{
      return false;
    }
  }

  final _formKey = GlobalKey<FormState>();
  String errorMessage = '';
  String message = '';
  final TextEditingController _emailController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(resizeToAvoidBottomInset: true, body: Stack(children: [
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
            // size shrinks so the whole screen always fits.
            final double availH = constraints.maxHeight;
            final bool compact = availH < 560;
            final double fieldH = availH < 420 ? 46 : (compact ? 54 : 72);
            final double cardPad = availH < 420 ? 12 : (compact ? 16 : 24);
            return Center(
              // Cap the form width on tablets and wide screens.
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        SizedBox(width: 60, height: 36, child: ElevatedButton(onPressed: () async {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Loginpage()));},
                            style: ButtonStyle( shape: WidgetStateProperty.all<RoundedRectangleBorder>( RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)) ), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                             child:  FittedBox(child: Text('B', style: TextStyle(fontFamily: 'SF compact', color: Colors.white, fontSize: 20,))),),),
                        SizedBox(height: compact ? 12 : 24),
                        Container(decoration: BoxDecoration(color: Colors.white38, borderRadius: BorderRadius.circular(20.r)),
                          child: Padding(padding: EdgeInsets.all(cardPad),
                            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text('You will receive a Email to Reset your password', style: TextStyle( fontFamily: 'SF compact', fontSize: compact ? 17 : 20, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 1 )),
                                SizedBox(height: compact ? 12 : 20),
                                Form(key: _formKey,
                                  child: Column(children: <Widget> [
                                    SizedBox(height: fieldH,
                                      child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration('Email','Enter your Email'), controller: _emailController,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Please Enter the Email Address";
                                          }
                                          if(!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]").hasMatch(value)) {
                                            return "Please Enter valid Email Address";
                                          }
                                          else {
                                            return null;
                                          }
                                        }, textInputAction: TextInputAction.done, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact'),),),
                                    Center( child: Text(errorMessage, style: const TextStyle(color: Colors.red),),),
                                  ],),),
                                SizedBox(height: compact ? 12 : 20),
                                SizedBox(height: compact ? 42 : 48, width: double.infinity, child: ElevatedButton(onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    try {
                                      await FirebaseAuth.instance.sendPasswordResetEmail(
                                          email: _emailController.text.trim());

                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Stack(clipBehavior: Clip.none,
                                        children: [ Container(padding: const EdgeInsets.all(16),height: 90.h,decoration: BoxDecoration(color: const Color(0xFF2d6a4f),borderRadius: BorderRadius.all(Radius.circular(20.r)),),
                                            child:  Row( children: [ SizedBox(width: 48.w,),Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [  Text("Sent",style: TextStyle(fontFamily: 'SF compact',fontSize: 18.sp,color: Colors.white),),
                                                Text("Check your Email to reset your password",style: TextStyle(fontFamily: 'SF compact',fontSize: 15.sp,color: Colors.white),maxLines: 2,overflow: TextOverflow.ellipsis,),],)),
                                            ],
                                            )),
                                          Positioned(bottom: 0.h,child: ClipRRect( borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.r)),child: SvgPicture.asset("Assets/Images/bubbles.svg",height: 48.h,width: 40.w,colorFilter: const ColorFilter.mode(Color(0xFF1e4634), BlendMode.srcIn),))),
                                          Positioned(top: -16.h,left: 0.w,child: SvgPicture.asset("Assets/Images/fail.svg",height: 40.h,colorFilter: const ColorFilter.mode(Color(0xFF1e4634), BlendMode.srcIn),)),

                                        ],
                                      ),behavior: SnackBarBehavior.floating,backgroundColor: Colors.transparent,elevation: 0,));

                                    } on FirebaseAuthException catch (error)
                                    {
                                      if (!context.mounted) return;

                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Stack(clipBehavior: Clip.none,
                                        children: [ Container(padding: const EdgeInsets.all(16),height: 90.h,decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.all(Radius.circular(20.r)),),
                                              child: Row( children: [ SizedBox(width: 48.w,),Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [   Text("Oh snap!",style: TextStyle(fontFamily: 'SF compact',fontSize: 18.sp,color: Colors.white),),const Spacer(),
                                                  Text(error.message!,style:  TextStyle(fontFamily: 'SF compact',fontSize: 14.sp,color: Colors.white),maxLines: 2,overflow: TextOverflow.ellipsis,),],)),
                                                ],
                                              )),
                                          Positioned(bottom: 0.h,child: ClipRRect( borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.r)),child: SvgPicture.asset("Assets/Images/bubbles.svg",height: 48.h,width: 40.w,colorFilter: const ColorFilter.mode(Color(0xFF801336), BlendMode.srcIn),))),
                                          Positioned(top: -16.h,left: 0.w,child: Stack(alignment: Alignment.center,
                                            children: [
                                              SvgPicture.asset("Assets/Images/fail.svg",height: 40.h,),
                                              Positioned(top: 10.h,child: SvgPicture.asset("Assets/Images/close.svg",height: 16.h,))
                                            ],
                                          )),

                                        ],
                                      ),behavior: SnackBarBehavior.floating,backgroundColor: Colors.transparent,elevation: 0,));
                                    }
                                    setState(() {});
                                  }
                                },
                                  style: ButtonStyle( shape: WidgetStateProperty.all<RoundedRectangleBorder>( RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                                  child: AutoSizeText('Reset Password', maxLines: 1, style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: compact ? 17 : 20), textAlign: TextAlign.center,),


                                ),
                                ),
                              ],
                            ),
                          )),
                      ],),
                    ),
                  ),
                );
              },
        ),
      ),

    ],),);

  }


}





