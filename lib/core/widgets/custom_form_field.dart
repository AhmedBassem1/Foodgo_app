import 'package:Foodgo_app/core/utils/app_style.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.suffixIcon,
    this.controller,
    required this.isPassword,
  });
  final String hintText;
  final Widget? suffixIcon;
  final TextEditingController? controller;

  final bool? isPassword;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.isPassword!;
    // TODO: implement initState
    super.initState();
  }
  void _togglePassword(){
    setState(() {
      _obscureText =! _obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorHeight: 24 ,
      cursorColor:Colors.black ,
      validator: (value){
        if (value == null || value.isEmpty){
          return 'Please fill ${widget.hintText}';
        }else{
          null;
        }
        return null;
      },
      obscureText: _obscureText,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
        hintText: widget.hintText,
        hintStyle: AppStyles.poppinsMedium16(context).copyWith(color: Colors.blueGrey),
        fillColor: Colors.white,
        filled: true,
        suffixIcon: widget.isPassword! ? GestureDetector(
          onTap: () => _togglePassword(),
          child: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: widget.suffixIcon,
          ),
        ) :  Padding(
          padding: const EdgeInsets.only(right: 12),
          child: widget.suffixIcon,
        ),

        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Color(0xffE1E1E1))
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Color(0xffE1E1E1))
        ),
          focusedErrorBorder:OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Color(0xffE1E1E1))
          ),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Color(0xffE1E1E1))
        ),
        disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Color(0xffE1E1E1))
        ),


      ),
    );
  }
}