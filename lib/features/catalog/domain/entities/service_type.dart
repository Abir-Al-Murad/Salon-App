enum ServiceType {
    haircut,
    manicure,
    pedicure,
    massage,
    facial,
    waxing,
    hairColoring,
    hairTreatment,
    bodyTreatment,
    spaPackage,
    other;

  static ServiceType parse(String raw) => switch (raw.toLowerCase()) {
  'haircut' || 'hair_cut' => ServiceType.haircut,
  _ => ServiceType.other,
};
}