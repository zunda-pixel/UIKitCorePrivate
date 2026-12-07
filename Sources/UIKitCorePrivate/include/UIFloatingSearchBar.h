#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Finds the currently rendered inline search control, including after UIKit replaces its text field.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateFloatingSearchControl(UIView *root)
  NS_SWIFT_NAME(floatingSearchControl(in:));

/// Returns the SwiftUI rendering host containing a floating bar control, including its glass.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateFloatingBarRenderingHost(UIView *control)
  NS_SWIFT_NAME(floatingBarRenderingHost(containing:));

NS_ASSUME_NONNULL_END
