import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Theme mode provider — follows system by default
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
