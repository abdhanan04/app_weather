import 'package:flutter/material.dart';


Color getTextColor(Color bg) {
return bg.computeLuminance() > 0.5 ? Colors.black : Colors.white;
}