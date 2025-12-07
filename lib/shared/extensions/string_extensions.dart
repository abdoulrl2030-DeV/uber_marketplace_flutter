import 'package:intl/intl.dart';

extension StringExtension on String {
  /// Valida se é um e-mail válido
  bool isValidEmail() {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(this);
  }

  /// Valida se é uma senha forte
  bool isStrongPassword() {
    return length >= 8 &&
        contains(RegExp(r'[A-Z]')) &&
        contains(RegExp(r'[a-z]')) &&
        contains(RegExp(r'[0-9]'));
  }

  /// Valida se é um telefone válido
  bool isValidPhone() {
    return RegExp(r'^[\d\s\-\+\(\)]{10,}$').hasMatch(this);
  }

  /// Capitaliza primeira letra
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Remove caracteres especiais
  String removeSpecialCharacters() {
    return replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  /// Mascara de CPF
  String maskCPF() {
    String digits = replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length != 11) return this;
    return '${digits.substring(0, 3)}.${digits.substring(3, 6)}.${digits.substring(6, 9)}-${digits.substring(9)}';
  }

  /// Mascara de telefone
  String maskPhone() {
    String digits = replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length < 10) return this;
    if (digits.length == 10) {
      return '(${digits.substring(0, 2)}) ${digits.substring(2, 6)}-${digits.substring(6)}';
    }
    return '(${digits.substring(0, 2)}) ${digits.substring(2, 7)}-${digits.substring(7)}';
  }

  /// Trunca texto com reticências
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  /// Converte para slug
  String toSlug() {
    return toLowerCase()
        .replaceAll(RegExp(r'\s+'), '-')
        .replaceAll(RegExp(r'[^\w\-]'), '')
        .replaceAll(RegExp(r'-+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }
}

extension DoubleExtension on double {
  /// Formata como moeda
  String toCurrency({
    String locale = 'pt_BR',
    String symbol = 'R\$',
  }) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
    );
    return formatter.format(this);
  }

  /// Arredonda para 2 casas decimais
  double roundTo(int decimal) {
    int fac = 1;
    for (int i = 0; i < decimal; i++) {
      fac *= 10;
    }
    return (this * fac).round() / fac;
  }
}

extension IntExtension on int {
  /// Formata como moeda
  String toCurrency({
    String locale = 'pt_BR',
    String symbol = 'R\$',
  }) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
    );
    return formatter.format(this);
  }

  /// Formata como porcentagem
  String toPercentage() {
    return '$this%';
  }

  /// Converte segundos em duração legível
  String secondsToString() {
    final duration = Duration(seconds: this);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    if (hours > 0) {
      return '$hours h ${minutes} m';
    } else if (minutes > 0) {
      return '$minutes m ${seconds} s';
    } else {
      return '${seconds} s';
    }
  }
}

extension DateTimeExtension on DateTime {
  /// Formata a data
  String format({
    String pattern = 'dd/MM/yyyy',
    String locale = 'pt_BR',
  }) {
    final formatter = DateFormat(pattern, locale);
    return formatter.format(this);
  }

  /// Formata data e hora
  String formatDateTime({
    String pattern = 'dd/MM/yyyy HH:mm',
    String locale = 'pt_BR',
  }) {
    final formatter = DateFormat(pattern, locale);
    return formatter.format(this);
  }

  /// Retorna diferença em texto legível
  String timeAgo() {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inDays >= 1) {
      return '${diff.inDays} dia${diff.inDays > 1 ? 's' : ''} atrás';
    } else if (diff.inHours >= 1) {
      return '${diff.inHours} hora${diff.inHours > 1 ? 's' : ''} atrás';
    } else if (diff.inMinutes >= 1) {
      return '${diff.inMinutes} minuto${diff.inMinutes > 1 ? 's' : ''} atrás';
    } else {
      return 'agora';
    }
  }

  /// Retorna se foi hoje
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Retorna se foi ontem
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }
}

extension ListExtension<T> on List<T> {
  /// Remove duplicatas
  List<T> removeDuplicates() {
    return toSet().toList();
  }

  /// Agrupa elementos
  Map<K, List<T>> groupBy<K>(K Function(T) keyFn) {
    final map = <K, List<T>>{};
    for (final item in this) {
      final key = keyFn(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// Retorna primeiro ou null
  T? firstOrNull() {
    return isEmpty ? null : first;
  }

  /// Retorna último ou null
  T? lastOrNull() {
    return isEmpty ? null : last;
  }
}
