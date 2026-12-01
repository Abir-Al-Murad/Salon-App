class ActionState {
  const ActionState({
    this.isLoading = false,
    this.error,
    this.success,
    this.value,
  });

  final bool isLoading;
  final String? error;
  final String? success;
  final Object? value;

  ActionState copyWith({
    bool? isLoading,
    String? error,
    String? success,
    bool clearError = false,
    bool clearSuccess = false,
    Object? value,
  }) => ActionState(
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : error ?? this.error,
    success: clearSuccess ? null : success ?? this.success,
    value: value ?? this.value,
  );
}
