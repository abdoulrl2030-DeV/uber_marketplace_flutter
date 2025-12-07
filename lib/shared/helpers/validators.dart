import 'package:flutter/material.dart';

class AppValidators {
  /// Valida e-mail
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-mail é obrigatório';
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(value)) {
      return 'E-mail inválido';
    }
    return null;
  }

  /// Valida senha
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Senha é obrigatória';
    }
    if (value.length < 8) {
      return 'Senha deve ter no mínimo 8 caracteres';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Senha deve conter uma letra maiúscula';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Senha deve conter uma letra minúscula';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Senha deve conter um número';
    }
    return null;
  }

  /// Valida telefone
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Telefone é obrigatório';
    }
    if (!RegExp(r'^[\d\s\-\+\(\)]{10,}$').hasMatch(value)) {
      return 'Telefone inválido';
    }
    return null;
  }

  /// Valida nome
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nome é obrigatório';
    }
    if (value.length < 3) {
      return 'Nome deve ter no mínimo 3 caracteres';
    }
    return null;
  }

  /// Valida CPF
  static String? validateCPF(String? value) {
    if (value == null || value.isEmpty) {
      return 'CPF é obrigatório';
    }

    String cleanCPF = value.replaceAll(RegExp(r'[^\d]'), '');

    if (cleanCPF.length != 11) {
      return 'CPF deve ter 11 dígitos';
    }

    if (RegExp(r'^(\d)\1{10}$').hasMatch(cleanCPF)) {
      return 'CPF inválido';
    }

    return null;
  }

  /// Valida campo não vazio
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName é obrigatório';
    }
    return null;
  }

  /// Valida URL
  static String? validateURL(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL é obrigatória';
    }
    if (!RegExp(
            r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$')
        .hasMatch(value)) {
      return 'URL inválida';
    }
    return null;
  }

  /// Valida se dois campos são iguais
  static String? validateMatch(String? value, String? otherValue, String fieldName) {
    if (value != otherValue) {
      return '$fieldName não corresponde';
    }
    return null;
  }

  /// Valida tamanho mínimo
  static String? validateMinLength(String? value, int minLength) {
    if (value == null || value.isEmpty) {
      return 'Campo é obrigatório';
    }
    if (value.length < minLength) {
      return 'Mínimo $minLength caracteres';
    }
    return null;
  }

  /// Valida tamanho máximo
  static String? validateMaxLength(String? value, int maxLength) {
    if (value == null || value.isEmpty) {
      return 'Campo é obrigatório';
    }
    if (value.length > maxLength) {
      return 'Máximo $maxLength caracteres';
    }
    return null;
  }
}
