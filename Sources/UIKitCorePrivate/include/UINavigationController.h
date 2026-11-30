#include "_UINavigationBarPalette.h"
@import Foundation;
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UINavigationController (UIViewController)

- (void)attachPalette:(UIView<UIKitCorePrivateNavigationBarPalette> *)palette isPinned:(BOOL)pinned;

@end

/// Returns the native title control currently hosted by the given navigation bar.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateNavigationBarTitleControl(
  UINavigationBar *navigationBar)
  NS_SWIFT_NAME(navigationBarTitleControl(in:));

NS_ASSUME_NONNULL_END
