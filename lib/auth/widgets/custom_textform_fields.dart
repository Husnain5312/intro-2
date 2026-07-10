import 'package:flutter/material.dart';

class CustomTextformFields extends StatefulWidget {
  final String text;
  final String hintText;
  final TextEditingController controller;
  final Widget prefix;
  final Widget? suffix;
  final String? Function(String?)? validator;
  final bool obscureText;

  const CustomTextformFields({
    super.key,
    required this.text,
    required this.controller,
    required this.hintText,
    required this.prefix,
    this.suffix,
    this.validator,
    required this.obscureText,
  });

  @override
  State<CustomTextformFields> createState() => _CustomTextformFieldsState();
}

class _CustomTextformFieldsState extends State<CustomTextformFields> {
  late bool obscure;
  @override
  void initState() {
    obscure = widget.obscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(children: [Text(widget.text)]),
        ),
        TextFormField(
          validator: widget.validator,
          controller: widget.controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: widget.hintText,
            prefix: widget.prefix,
            suffix: widget.obscureText?IconButton(onPressed: (){
              setState(() {
                obscure = !obscure;
              });
            }, icon: Icon(
              obscure?Icons.visibility_off:Icons.visibility
            )
            ):widget.suffix,
          ),
          obscureText: obscure,
        ),
      ],
    );
  }
}
