class CatchRecord {
  // ... existing fields ...
  final bool isPublic;
  final bool isSecretSpot; // NEW: Hides exact GPS from other anglers

  CatchRecord({
    // ... existing parameters ...
    this.isPublic = true,
    this.isSecretSpot = false,
  });

  Map<String, dynamic> toMap() => {
        // ... existing fields ...
        'is_public': isPublic ? 1 : 0,
        'is_secret_spot': isSecretSpot ? 1 : 0,
      };

  factory CatchRecord.fromMap(Map<String, dynamic> map) => CatchRecord(
        // ... existing fields ...
        isPublic: (map['is_public'] ?? 1) == 1,
        isSecretSpot: (map['is_secret_spot'] ?? 0) == 1,
      );
}
