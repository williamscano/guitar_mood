import 'package:flutter/material.dart';

//guarda el ìndex de la pestaña actual (0=Ànimos, 1=Explorar, 2=Favoritos, 3=Perfil)
final ValueNotifier<int> currentTabIndex = ValueNotifier<int>(0);

// Guarda el texto que el usuario quiere buscar
final ValueNotifier<String> searchQuery = ValueNotifier<String>('');

// Guarda el idioma actual de la app
final ValueNotifier<Locale> appLocale = ValueNotifier(const Locale('es'));
