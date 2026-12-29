class _AdressType {
  static const String HOME = 'h';
  static const String OFFICE = 'o';
  static const String NEIGHBOR = 'n';
  static const String OTHER = 'ot';
}

enum AdressType {
  home(_AdressType.HOME),
  office(_AdressType.OFFICE),
  neighbor(_AdressType.NEIGHBOR),
  other(_AdressType.OTHER);

  final String id;
  const AdressType(this.id);
}
