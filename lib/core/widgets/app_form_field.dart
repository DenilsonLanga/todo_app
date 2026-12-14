import 'package:flutter/material.dart';

class AppFormField extends StatefulWidget {

  final String label;
  final bool isObscured;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  const AppFormField({ super.key, required this.label, this.isObscured = false,  this.validator,  this.controller, this.focusNode });

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  late bool _isObscured;
  @override
  void initState() {
    super.initState();
  _isObscured = widget.isObscured;  
  }
   @override
   Widget build(BuildContext context) {
       return TextFormField(
        obscureText: _isObscured,
        validator: widget.validator,
        controller: widget.controller,
        focusNode: widget.focusNode,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey.withAlpha(50),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10)
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(20)
          ),
          label: Text(widget.label),
          suffixIcon: !widget.isObscured ? null : IconButton(
            onPressed: (){
              setState(() {
                _isObscured = !_isObscured;
              });
            }, 
            icon: Icon( _isObscured ? Icons.visibility : Icons.visibility_off))
        ),
       );
  }
}