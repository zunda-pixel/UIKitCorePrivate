//
//   Declared from the Objective-C runtime of iOS 27.3 (Simulator).
//
#ifndef UIViewController_UIKitCorePrivate_h
#define UIViewController_UIKitCorePrivate_h
@import Foundation;
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIViewController (UIKitCorePrivateHostingNavigationBar)

/// The navigation bar where a tab bar controller in `UITabBarControllerModeTabSidebar` puts the standard sidebar toggle,
/// asked of its selected view controller.
///
/// `UIViewController` returns the bar of its only child, and nil when it has no child or more than one.
/// `UINavigationController` returns its own navigation bar, and nil while the bar is hidden.
/// Override it to put the toggle in the bar of a navigation controller nested deeper, so that the bar lays out its
/// title after the toggle.
- (nullable UINavigationBar *)_hostingNavigationBar NS_SWIFT_NAME(hostingNavigationBar());

@end

NS_ASSUME_NONNULL_END

#endif /* UIViewController_UIKitCorePrivate_h */
