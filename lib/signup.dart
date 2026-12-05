import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'loadingdialogue.dart';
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
  // Allow every orientation so the layout can respond to landscape,
  // portrait and split screen instead of being locked to portrait.
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const MaterialApp(home: Signup()));
}


class Signup extends StatefulWidget{
  const Signup({super.key});


  @override
  State<StatefulWidget> createState() {
    return SignupState();
  }
}

class SignupState extends State<Signup>{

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
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpassController = TextEditingController();
  String errorMessage = '';
  final firestore = FirebaseFirestore.instance;
  get data => null;


  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold( body: Stack(children: [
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
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Container(decoration: BoxDecoration(color: Colors.white38, borderRadius: BorderRadius.circular(20.r)),
                          child: Padding(padding: EdgeInsets.all(20.w),
                            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                              ClipRRect(borderRadius: BorderRadius.circular(14.r),
                                child: Image.asset('Assets/Images/proton-hero.jpg', height: 150, width: double.infinity, fit: BoxFit.cover),
                              ),
                              SizedBox(height: 16.h),
                              Text('Signup', style: TextStyle( fontFamily: 'SF compact', fontSize: 35.sp, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 1 )),
                              SizedBox(height: 12.h),
                              Form( key: _formKey,
                                child: Column(children: <Widget> [
                                  SizedBox(height: 72,
                                    child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17.w, cursorWidth: 10.w, decoration: ShapeOfBox().textInputDecoration('Username','Enter the username'), controller: _usernameController,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Please Enter your Username';
                                        }
                                        if(!RegExp("^[\\^]*[a-zA-Z]+[\\^]*[0-9]*[\\^]*").hasMatch(value)) {
                                            return "Invali Username format";
                                          }
                                        else {
                                          return null;
                                        }
                                      }, textInputAction: TextInputAction.next, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact')),
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(height: 72,
                                    child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17.w, cursorWidth: 10.w, decoration: ShapeOfBox().textInputDecoration('Email','Enter your Email'), controller: _emailController,
                                      validator: ( value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please Enter the Email Address";
                                        }
                                        if(!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]").hasMatch(value)) {
                                          return "Invalid Email format";
                                        }
                                        else {
                                          return null;
                                        }
                                      }, textInputAction: TextInputAction.next, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact')),
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(height: 72,
                                    child: TextFormField(obscureText: true, cursorColor: Colors.blue, cursorHeight: 17.w, cursorWidth: 10.w, decoration: ShapeOfBox().textInputDecoration( 'Password', 'Enter the Password',), controller: _passwordController, keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if(value!.isEmpty){
                                          return "Please Enter your Password";
                                        }else{
                                          //call function to check password
                                          bool result = validatePassword(value);
                                          if(result){
                                            // create account event
                                            return null;
                                          }else{
                                            return " Password should be Standard";
                                          }
                                        }
                                      } , textInputAction: TextInputAction.next, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact')),
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(height: 72,
                                    child: TextFormField(obscureText: true, cursorColor: Colors.blue, cursorHeight: 17.w, cursorWidth: 10.w, decoration: ShapeOfBox().textInputDecoration( 'Confirm Password', 'Confirm the Password'), controller: _confirmpassController, keyboardType: TextInputType.text,
                                      validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Confirm your Password ';
                                      }
                                       else if(_passwordController.text!=_confirmpassController.text) {
                                        return "Password do not match";
                                      }else {
                                        return null;
                                      }
                                      }, textInputAction: TextInputAction.go, style: const TextStyle(fontSize: 15, fontFamily: 'SF compact')),
                                  ),
                                  Padding(padding: EdgeInsets.only(top: 7.h),
                                    child: Center( child: Text(errorMessage, style: const TextStyle(color: Colors.red),),),),
                                ],),
                              ),
                              SizedBox(height: 16.h),
                              SizedBox(width: double.infinity, height: 48,
                                child: ElevatedButton(onPressed: () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Loginpage()));},
                                  style: ButtonStyle(shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(17.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                                child: FittedBox(child: Text('Back', style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: 25.sp),)),
                                ),
                              ),
                            ],),
                          ),),
                        SizedBox(height: 30.h),
                        SizedBox(height: 90.w, width: 90.w, child: ElevatedButton(onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                               await firestore.collection("SI users").add({
                                 "Username" : _usernameController.text,
                                 "Email" : _emailController.text,
                                 "Password" : _passwordController.text,
                               });
                               await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                  email: _emailController.text,
                                  password: _passwordController.text)
                               .then((value) {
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
                                children: [ Container(padding: const EdgeInsets.all(16),height: 90,decoration: const BoxDecoration(color: Colors.red,borderRadius: BorderRadius.all(Radius.circular(20)),),
                                    child: Row( children: [ const SizedBox(width: 48,),Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [ const Text("Oh snap!",style: TextStyle(fontFamily: 'SF compact',fontSize: 18,color: Colors.white),),const Spacer(),
                                        Text(error.message!,style: const TextStyle(fontFamily: 'SF compact',fontSize: 14,color: Colors.white),maxLines: 2,overflow: TextOverflow.ellipsis,),],)),
                                    ],
                                    )),
                                  Positioned(bottom: 0,child: ClipRRect( borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20)),child: SvgPicture.asset("Assets/Images/bubbles.svg",height: 48,width: 40,colorFilter: const ColorFilter.mode(Color(0xFF801336), BlendMode.srcIn),))),
                                  Positioned(top: -10,left: 0,child: Stack(alignment: Alignment.center,
                                    children: [
                                      SvgPicture.asset("Assets/Images/fail.svg",height: 40,),
                                      Positioned(top: 10,child: SvgPicture.asset("Assets/Images/close.svg",height: 16,alignment: Alignment.center,))
                                    ],
                                  )),

                                ],
                              ),behavior: SnackBarBehavior.floating,backgroundColor: Colors.transparent,elevation: 0,));


                            }
                            setState(() {});
                          }

                        },
                          style: ButtonStyle(shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(200.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),



                          child:  Stack(
                                children: [
                                  Center(
                                    child: FittedBox(
                                      child: Text('Sp', style: TextStyle(fontFamily: 'SF compact',
                                        fontSize: 50.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white70,),),
                                    ),
                                  ),

                                ],
                              ),

                          ),
                        ),
                      ],),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
  ]));

  }

}









class ShapeOfBox {
  get labelStyle => TextStyle(fontSize: 15.sp,fontFamily: 'SF compact',);

  get hintStyle => TextStyle(fontSize: 15.sp,fontFamily: 'SF compact',);






  InputDecoration textInputDecoration([String lableText = "", String hintText = "" ,]) {


    return InputDecoration(
      hintStyle: hintStyle,
      labelStyle: labelStyle,
      labelText: lableText,
      errorStyle: TextStyle(fontSize: 12.sp,color: Colors.red,fontFamily: 'SF compact',),

      hintText: hintText,
      fillColor: Colors.transparent,
      filled: true,
      contentPadding: EdgeInsets.fromLTRB(20.w, 10.w, 20.w, 5.w),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r), borderSide: BorderSide(color: Colors.grey,width: 2.w,),),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r), borderSide: BorderSide(color: Colors.grey.shade200,width: 2.w)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r),borderSide:  BorderSide(color: Colors.red,width: 2.w),),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100.r),borderSide:  BorderSide(color: Colors.red, width: 2.w),),


    );
  }
}
