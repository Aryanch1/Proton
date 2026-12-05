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
                // size shrinks, and in landscape the card and the round
                // action button sit side by side, so the whole screen
                // always fits with nothing cut off.
                final double availH = constraints.maxHeight;
                final double availW = constraints.maxWidth;
                final bool sideBySide = availW > availH;
                final bool compact = availH < 560;
                final double fieldH = availH < 420 ? 46 : (compact ? 52 : 72);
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
                              Text('Signup', style: TextStyle( fontFamily: 'SF compact', fontSize: titleSize, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 1 )),
                              SizedBox(height: compact ? 8 : 12),
                              Form( key: _formKey,
                                child: Column(children: <Widget> [
                                  SizedBox(height: fieldH,
                                    child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration('Username','Enter the username'), controller: _usernameController,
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
                                  SizedBox(height: fieldH,
                                    child: TextFormField(cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration('Email','Enter your Email'), controller: _emailController,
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
                                  SizedBox(height: fieldH,
                                    child: TextFormField(obscureText: true, cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration( 'Password', 'Enter the Password',), controller: _passwordController, keyboardType: TextInputType.text,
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
                                  SizedBox(height: fieldH,
                                    child: TextFormField(obscureText: true, cursorColor: Colors.blue, cursorHeight: 17, cursorWidth: 10, decoration: ShapeOfBox().textInputDecoration( 'Confirm Password', 'Confirm the Password'), controller: _confirmpassController, keyboardType: TextInputType.text,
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
                                  Padding(padding: const EdgeInsets.only(top: 7),
                                    child: Center( child: Text(errorMessage, style: const TextStyle(color: Colors.red),),),),
                                ],),
                              ),
                              SizedBox(height: compact ? 10 : 16),
                              SizedBox(width: double.infinity, height: compact ? 42 : 48,
                                child: ElevatedButton(onPressed: () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Loginpage()));},
                                  style: ButtonStyle(shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(17.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),
                                child: FittedBox(child: Text('Back', style: TextStyle(color: Colors.white, fontFamily: 'SF compact', fontSize: compact ? 20 : 25),)),
                                ),
                              ),
                            ],),
                          ),))),
                        SizedBox(height: gapAction, width: gapAction),
                        SizedBox(height: circleD, width: circleD, child: ElevatedButton(onPressed: () async {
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
                          style: ButtonStyle(padding: WidgetStateProperty.all(EdgeInsets.zero), shape: WidgetStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(200.r))), backgroundColor: WidgetStateProperty.all<Color>(Colors.blue,),),



                          child:  Stack(
                                children: [
                                  Center(
                                    child: FittedBox(
                                      child: Text('Sp', style: TextStyle(fontFamily: 'SF compact',
                                        fontSize: compact ? 30 : 50,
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
                  );
                },
        ),
      ),
  ]));

  }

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
