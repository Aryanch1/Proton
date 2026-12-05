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
    return Scaffold(body: Stack(children: [
      // Full bleed vibrant background on every screen size.
      const Positioned.fill(
        child: Image(image: AssetImage('Assets/Images/proton-bg.jpg'), fit: BoxFit.cover),
      ),
      SafeArea(
        // One single scroll view for the whole screen: the content is
        // centered when there is room and scrolls only when the
        // keyboard or a short landscape screen makes it necessary.
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  // Cap the form width on tablets and wide screens.
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        SizedBox(width: 60.w, height: 36, child: ElevatedButton(onPressed: () async {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Loginpage()));},
                            style: ButtonStyle( shape: WidgetStateProperty.all<RoundedRectangleBorder>( RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)) ), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                             child:  FittedBox(child: Text('B', style: TextStyle(fontFamily: 'SF compact', color: Colors.white, fontSize: 20.sp,))),),),
                        SizedBox(height: 24.h),
                        Container(decoration: BoxDecoration(color: Colors.white38, borderRadius: BorderRadius.circular(20.r)),
                          child: Padding(padding: EdgeInsets.all(24.w),
                            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text('You will receive a Email to Reset your password', style: TextStyle( fontFamily: 'SF compact', fontSize: 20.sp, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 1 )),
                                SizedBox(height: 20.h),
                                Form(key: _formKey,
                                  child: Column(children: <Widget> [
                                    SizedBox(height: 72,
                                      child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17.w, cursorWidth: 10.w, decoration: ShapeOfBox().textInputDecoration('Email','Enter your Email'), controller: _emailController,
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
                                SizedBox(height: 20.h),
                                SizedBox(height: 48, width: double.infinity, child: ElevatedButton(onPressed: () async {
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
                                  child: AutoSizeText('Reset Password', maxLines: 1, style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: 20.sp), textAlign: TextAlign.center,),


                                ),
                                ),
                              ],
                            ),
                          )),
                      ],),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),

    ],),);

  }


}





