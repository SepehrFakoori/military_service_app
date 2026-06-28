// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'on_boarding_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OnBoardingViewModel)
final onBoardingViewModelProvider = OnBoardingViewModelProvider._();

final class OnBoardingViewModelProvider
    extends $NotifierProvider<OnBoardingViewModel, OnBoardingState> {
  OnBoardingViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onBoardingViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onBoardingViewModelHash();

  @$internal
  @override
  OnBoardingViewModel create() => OnBoardingViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OnBoardingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OnBoardingState>(value),
    );
  }
}

String _$onBoardingViewModelHash() =>
    r'eb49e667c8206ccb2204c827c018318fec25a505';

abstract class _$OnBoardingViewModel extends $Notifier<OnBoardingState> {
  OnBoardingState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OnBoardingState, OnBoardingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OnBoardingState, OnBoardingState>,
              OnBoardingState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
