class RegistrationData {
  const RegistrationData({
    required this.name,
    required this.email,
    required this.registeredAt,
  });

  final String name;
  final String email;
  final DateTime registeredAt;

  static const List<String> _months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  String get formattedRegisteredAt {
    final day = registeredAt.day.toString().padLeft(2, '0');
    final hour = registeredAt.hour.toString().padLeft(2, '0');
    final minute = registeredAt.minute.toString().padLeft(2, '0');
    final month = _months[registeredAt.month - 1];
    return '$day $month ${registeredAt.year}, $hour.$minute';
  }
}
