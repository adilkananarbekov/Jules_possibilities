import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// Since we cannot generate a real font file from SVGs in this environment,
// we map the requested icons to the closest available Cupertino/Material icons.
class AppIcons {
  static const IconData home = CupertinoIcons.home;
  static const IconData homeFilled = CupertinoIcons.house_fill;

  static const IconData search = CupertinoIcons.search;

  static const IconData message = CupertinoIcons.chat_bubble;
  static const IconData messageFilled = CupertinoIcons.chat_bubble_fill;

  static const IconData profile = CupertinoIcons.person;
  static const IconData profileFilled = CupertinoIcons.person_fill;

  static const IconData add = CupertinoIcons.add;
  static const IconData share = CupertinoIcons.share;
  static const IconData more = CupertinoIcons.ellipsis;
  static const IconData back = CupertinoIcons.back;
}
