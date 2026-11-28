#ifndef UIKitCorePrivateChatBalloon_h
#define UIKitCorePrivateChatBalloon_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatBalloonCreate(void)
  NS_SWIFT_NAME(makeChatBalloon());

UIKIT_EXTERN void UIKitCorePrivateChatBalloonConfigure(UIView *view, BOOL outgoing, BOOL hasTail, CGFloat radius, UIColor *fill)
  NS_SWIFT_NAME(configureChatBalloon(_:outgoing:hasTail:radius:fill:));

UIKIT_EXTERN void UIKitCorePrivateChatBalloonPrepare(UIView *view)
  NS_SWIFT_NAME(prepareChatBalloon(_:));

UIKIT_EXTERN UIBezierPath * _Nullable UIKitCorePrivateChatBalloonPreviewPath(UIView *view)
  NS_SWIFT_NAME(chatBalloonPreviewPath(_:));

/// A view that marks the area a gradient spans, such as the visible part of a transcript.
/// Gradient views follow its position on screen, so it has to be in the same window and must not be
/// transparent: with an alpha of zero the gradient views show only their first color.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatGradientReferenceCreate(void)
  NS_SWIFT_NAME(makeChatGradientReference());

/// Sets the area of the gradient, in the coordinate space of the reference view.
UIKIT_EXTERN void UIKitCorePrivateChatGradientReferenceSetGradientFrame(UIView *reference, CGRect frame)
  NS_SWIFT_NAME(setChatGradientFrame(_:frame:));

/// A view that shows the part of a top-to-bottom gradient that lies under it, as if the gradient
/// filled the reference view. It keeps following the reference view as either of them moves.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatGradientCreate(void)
  NS_SWIFT_NAME(makeChatGradient());

UIKIT_EXTERN void UIKitCorePrivateChatGradientConfigure(UIView *gradient, NSArray<UIColor *> *colors, UIView * _Nullable reference)
  NS_SWIFT_NAME(configureChatGradient(_:colors:reference:));

NS_ASSUME_NONNULL_END

#endif
