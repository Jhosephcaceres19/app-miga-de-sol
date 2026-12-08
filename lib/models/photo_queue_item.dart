class PhotoQueueItem {
  const PhotoQueueItem({
    required this.assetId,
    required this.fileName,
    required this.createdAt,
    required this.mimeType,
    this.attempts = 0,
    this.nextAttemptAt,
    this.lastError,
  });

  final String assetId;
  final String fileName;
  final DateTime createdAt;
  final String? mimeType;
  final int attempts;
  final DateTime? nextAttemptAt;
  final String? lastError;

  Map<String, Object?> toMap() => {
    'asset_id': assetId,
    'file_name': fileName,
    'created_at': createdAt.millisecondsSinceEpoch,
    'mime_type': mimeType,
    'attempts': attempts,
    'next_attempt_at': nextAttemptAt?.millisecondsSinceEpoch,
    'last_error': lastError,
    'status': 'pending',
  };

  factory PhotoQueueItem.fromMap(Map<String, Object?> map) => PhotoQueueItem(
    assetId: map['asset_id']! as String,
    fileName: map['file_name']! as String,
    createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at']! as int),
    mimeType: map['mime_type'] as String?,
    attempts: map['attempts'] as int? ?? 0,
    nextAttemptAt: map['next_attempt_at'] == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(map['next_attempt_at']! as int),
    lastError: map['last_error'] as String?,
  );
}
