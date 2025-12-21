import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/material.dart';
import '../../core/services/language_service.dart';

part 'language_store.g.dart';

@singleton
class LanguageStore = _LanguageStore with _$LanguageStore;

abstract class _LanguageStore with Store {
  final LanguageService _languageService;
  
  _LanguageStore(this._languageService);
  
  @observable
  Locale currentLocale = const Locale('en');
  
  @action
  Future<void> initialize() async {
    final savedLocale = await _languageService.getSavedLocale();
    if (savedLocale != null) {
      currentLocale = savedLocale;
    }
  }
  
  @action
  Future<void> setLocale(Locale locale) async {
    currentLocale = locale;
    await _languageService.saveLocale(locale);
  }
  
  List<Locale> get supportedLocales => _languageService.getSupportedLocales();
  
  String getLanguageName(Locale locale) => _languageService.getLanguageName(locale);
}

