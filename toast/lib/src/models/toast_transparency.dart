/// The available transparency types of a toast
///
/// - [transparent]: Fully transparent background
/// - [translucent]: Translucent background
/// - [semiOpaque]: Semi opaque background
/// - [opaque]: Fully opaque background
enum ToastTransparency { transparent, translucent, semiOpaque, opaque }

extension ToastTransparencyExtension on ToastTransparency {
  /// Returns the appropriate aplha values for the transparency types
  int get alpha {
    return switch (this) {
      ToastTransparency.transparent => 0,
      ToastTransparency.translucent => 128,
      ToastTransparency.semiOpaque => 200,
      ToastTransparency.opaque => 255,
    };
  }
}
