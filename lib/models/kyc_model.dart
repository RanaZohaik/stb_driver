enum KycStatus {
  pending,
  underReview,
  verified,
  failed,
  retry,
  manuallyApproved,
}

extension KycStatusExt on KycStatus {
  String get label {
    switch (this) {
      case KycStatus.pending:
        return 'Pending';
      case KycStatus.underReview:
        return 'Under Review';
      case KycStatus.verified:
        return 'Verified';
      case KycStatus.failed:
        return 'Failed';
      case KycStatus.retry:
        return 'Retry';
      case KycStatus.manuallyApproved:
        return 'Manually Approved';
    }
  }

  static KycStatus fromString(String s) {
    return KycStatus.values.firstWhere(
      (e) => e.toString().split('.').last == s,
      orElse: () => KycStatus.pending,
    );
  }
}
