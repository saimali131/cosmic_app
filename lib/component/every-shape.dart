import 'package:flutter/material.dart';

class Everyshape extends StatefulWidget {
  const Everyshape({
    super.key,
    required this.height,
    required this.width,
    required this.text,
    required this.textcolor,
    required this.containercolor,
    required this.textalign,
    required this.textsize, required this.fontWeight,
  });

  @override
  State<Everyshape> createState() => _EveryshapeState();
  final double height;
  final double width;
  final String text;
  final Color textcolor;
  final Color containercolor;
  final Alignment textalign;
  final double textsize;
  final dynamic fontWeight;
}

class _EveryshapeState extends State<Everyshape> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          color: widget.containercolor,
          borderRadius: BorderRadius.circular(30),
          border: BoxBorder.all(color: Colors.white),
        ),
        alignment: widget.textalign,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            widget.text,
            style: TextStyle(
              color: widget.textcolor,
              fontSize: widget.textsize,
              fontWeight: widget.fontWeight,
            ),
          ),
        ),
      ),
    );
  }
}
