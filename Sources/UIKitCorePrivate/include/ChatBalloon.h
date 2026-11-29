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

/// What ChatKit's balloon of a text message shows.
NS_SWIFT_NAME(ChatTextBalloonContent)
@interface UIKitCorePrivateChatTextBalloonContent : NSObject
/// The text. A range with `NSLinkAttributeName` is shown as a link, as ChatKit styles the links of a message.
@property (nonatomic, readonly, copy) NSAttributedString *text;
@property (nonatomic, readonly) BOOL isFromMe;
@property (nonatomic, readonly) BOOL hasTail;
/// The widest the balloon may be.
@property (nonatomic, readonly) CGFloat maxWidth;
/// The color of the balloon. With nil the balloon has ChatKit's own color for its side.
@property (nonatomic, nullable, strong) UIColor *fill;
/// The colors of the gradient of the balloon, top to bottom, used with `gradientReference` and without `fill`.
/// With nil the gradient has ChatKit's own colors.
@property (nonatomic, nullable, copy) NSArray<UIColor *> *gradientColors;
/// The view that the gradient spans (`UIKitCorePrivateChatGradientReferenceCreate`).
@property (nonatomic, nullable, weak) UIView *gradientReference;
- (instancetype)initWithText:(NSAttributedString *)text isFromMe:(BOOL)isFromMe hasTail:(BOOL)hasTail
                    maxWidth:(CGFloat)maxWidth NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;
@end

/// A view for ChatKit's balloon of a text message, with its text, as Messages shows a message in its transcript.
/// It is empty until `UIKitCorePrivateChatTextBalloonConfigure`. It does not take touches.
UIKIT_EXTERN UIView *UIKitCorePrivateChatTextBalloonCreate(void)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(makeChatTextBalloon());

/// Shows `content` in a view made by `UIKitCorePrivateChatTextBalloonCreate`: the balloon is made from an item of
/// a message with the text, the way Messages makes the balloon of a message part. ChatKit is given the text and
/// the side of the message, in this process: no sender and no identifier of the real message.
/// After this the view answers `sizeThatFits:` and `intrinsicContentSize` with the size ChatKit gives the
/// balloon, rounded up to the pixel.
/// Returns NO when ChatKit does not have the classes (checked on iOS 27.3): the view is then empty.
UIKIT_EXTERN BOOL UIKitCorePrivateChatTextBalloonConfigure(UIView *balloon, UIKitCorePrivateChatTextBalloonContent *content)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(configureChatTextBalloon(_:content:));

/// Another view with the same balloon, at its size: the copy that Messages lifts off the transcript when it
/// shows the Tapback picker over a message. Nil when the view has no balloon.
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatTextBalloonCopy(UIView *balloon)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(copyChatTextBalloon(_:));

/// The outline of the balloon, in the coordinates of the view.
UIKIT_EXTERN UIBezierPath * _Nullable UIKitCorePrivateChatTextBalloonPreviewPath(UIView *balloon)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(chatTextBalloonPreviewPath(_:));

/// The link (`NSLinkAttributeName` of the content) of the text at `point`, in the coordinates of the view.
UIKIT_EXTERN NSURL * _Nullable UIKitCorePrivateChatTextBalloonLinkAtPoint(UIView *balloon, CGPoint point)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(chatTextBalloonLink(_:at:));

NS_ASSUME_NONNULL_END

#endif
