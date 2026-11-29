#ifndef UIKitCorePrivateChatTapbackPicker_h
#define UIKitCorePrivateChatTapbackPicker_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// A message as the Tapback picker is given it: its text and its side.
NS_SWIFT_NAME(ChatTapbackMessage)
@interface UIKitCorePrivateChatTapbackMessage : NSObject
@property (nonatomic, readonly, copy) NSString *text;
@property (nonatomic, readonly) BOOL isFromMe;
/// The emoji of the reactions on the message. For the message that the picker is for, leave out the reactions of
/// the user: those are given as `ownReactions`.
@property (nonatomic, readonly, copy) NSArray<NSString *> *reactions;
- (instancetype)initWithText:(NSString *)text isFromMe:(BOOL)isFromMe reactions:(NSArray<NSString *> *)reactions
  NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;
@end

/// ChatKit's Tapback picker, as the accessory view that Messages attaches to the context menu of a balloon.
/// Return it from `contextMenuInteraction(_:accessoriesForMenuWith:)` of an interaction made by
/// `makeContextMenuInteractionWithAccessories(delegate:)`: UIKit and ChatKit then place it above the preview,
/// with its tail at the top corner of the balloon (the side of the message picks the corner).
///
/// `messages` are the messages of the transcript around the one that the picker is for, oldest first, and
/// `messageIndex` is the index of that one among them. ChatKit suggests reactions from them, as Messages does
/// from its transcript. Returns nil when `messageIndex` is out of range.
/// `ownReactions` are the emoji of the reactions the user already has on the message. They are shown as selected.
/// Messages lets a person have one Tapback on a message: ChatKit selects the last one, and adds it to the
/// suggestions when it is not there. The others are marked as selected when the picker has them among the
/// classic Tapbacks and its suggestions, and are not shown otherwise.
/// `onEmoji` is called when a reaction is chosen, whether it was selected or not: the caller decides whether
/// choosing adds or removes it. The six classic Tapbacks are given and taken as their emoji (❤️ 👍 👎 😂 ‼️ ❓).
/// `onEmojiInputChange` is called with YES when the emoji keyboard is about to open from the tail button, and
/// with NO when the picker returns to its suggestions.
/// `onDismissRequest` is called when the picker asks for the menu to be closed.
///
/// ChatKit is given the text and the side of each message, in this process: no sender, no identifier of the real
/// message and no attachments. Stickers and Genmoji are turned off.
/// Returns nil when ChatKit does not have the classes (checked on iOS 27.3).
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatTapbackPickerCreate(
  CGRect layoutBounds, NSArray<UIKitCorePrivateChatTapbackMessage *> *messages, NSInteger messageIndex,
  NSArray<NSString *> *ownReactions,
  void (^onEmoji)(NSString *emoji),
  void (^onEmojiInputChange)(BOOL isActive),
  void (^onDismissRequest)(void)
) NS_SWIFT_UI_ACTOR
  NS_SWIFT_NAME(makeChatTapbackPicker(layoutBounds:messages:messageIndex:ownReactions:onEmoji:onEmojiInputChange:onDismissRequest:));

/// A view for ChatKit's pile of the Tapbacks on a balloon, as Messages shows it at the top corner of the balloon.
/// It is empty until `UIKitCorePrivateChatTapbackPileConfigure`. It does not take touches.
UIKIT_EXTERN UIView *UIKitCorePrivateChatTapbackPileCreate(void)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(makeChatTapbackPile());

/// Shows `reactions` (the emoji of the reactions of other people, one for each person) and `ownReactions` (those
/// of the user) in a pile made by `UIKitCorePrivateChatTapbackPileCreate`. `isFromMe` is the side of the message
/// they are on, `width` the width of the transcript, and `gradientReference` the view that the gradient of the
/// balloons spans (`UIKitCorePrivateChatGradientReferenceCreate`).
/// After this the view answers `sizeThatFits:` and `intrinsicContentSize` with the size of the pile; with no
/// reactions the pile is empty and its size is zero.
/// Returns NO when ChatKit does not have the classes (checked on iOS 27.3): the pile is then empty.
UIKIT_EXTERN BOOL UIKitCorePrivateChatTapbackPileConfigure(
  UIView *pile, NSArray<NSString *> *reactions, NSArray<NSString *> *ownReactions, BOOL isFromMe, CGFloat width,
  UIView * _Nullable gradientReference
) NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(configureChatTapbackPile(_:reactions:ownReactions:isFromMe:width:gradientReference:));

/// Where Messages puts the pile on the balloon (checked on iOS 27.3). `vertical` is the top of the pile from the
/// top of the balloon: it is negative, since the pile is partly above the balloon. `horizontal` is how far the pile
/// goes past the outer edge of the balloon: the trailing edge of a received message and the leading edge of a
/// sent one. Zero when ChatKit does not have the values.
UIKIT_EXTERN UIOffset UIKitCorePrivateChatTapbackPilePlacement(void)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(chatTapbackPilePlacement());

/// ChatKit's full-screen Tapback picker: what Messages shows when a Tapback on a balloon is tapped. It dims the
/// transcript, shows `balloon` in place of the balloon of the message, and shows the picker above it with its tail
/// at the top corner of the balloon. There is no context menu.
///
/// Add the returned view controller as a child of the view controller of the transcript, with its view covering
/// the transcript. The overlay starts its animation when its view appears.
/// `pile` is the pile of Tapbacks on the balloon of the message (`UIKitCorePrivateChatTapbackPileCreate`), in the
/// transcript: ChatKit grows the picker out of it and hides it while the picker is shown. Without one the picker
/// just appears.
/// `balloon` is a copy of the balloon of the message for the overlay to show: the overlay puts it in its own view
/// and moves it. `width` is the width of the transcript. `balloonFrame` is asked for the frame of the balloon of
/// the message, in the coordinates of `container`, the view of the overlay; it is asked again on each layout.
/// `onBalloonHiddenChange` is called with YES when the overlay has put `balloon` over the balloon of the message
/// and the caller should hide its own, and with NO when the caller should show it again.
///
/// `messages`, `messageIndex`, `ownReactions`, `onEmoji` and `onEmojiInputChange` are as in `UIKitCorePrivateChatTapbackPickerCreate`. After
/// `onEmoji` the overlay closes itself.
/// `onDismiss` is called once, when the overlay has finished closing: after a reaction was chosen, after a tap
/// outside the picker, or after `UIKitCorePrivateChatTapbackOverlayDismiss`. Remove the view controller there.
///
/// Who reacted is not shown. Stickers and Genmoji are turned off.
/// Returns nil when ChatKit does not have the classes (checked on iOS 27.3).
UIKIT_EXTERN UIViewController * _Nullable UIKitCorePrivateChatTapbackOverlayCreate(
  UIView *balloon, UIView * _Nullable pile, CGFloat width, CGRect (^balloonFrame)(UIView *container),
  NSArray<UIKitCorePrivateChatTapbackMessage *> *messages, NSInteger messageIndex, NSArray<NSString *> *ownReactions,
  void (^onEmoji)(NSString *emoji),
  void (^onEmojiInputChange)(BOOL isActive),
  void (^onBalloonHiddenChange)(BOOL isHidden),
  void (^onDismiss)(void)
) NS_SWIFT_UI_ACTOR
  NS_SWIFT_NAME(makeChatTapbackOverlay(balloon:pile:width:balloonFrame:messages:messageIndex:ownReactions:onEmoji:onEmojiInputChange:onBalloonHiddenChange:onDismiss:));

/// Closes an overlay made by `UIKitCorePrivateChatTapbackOverlayCreate`. `onDismiss` is called when it has closed:
/// before this returns when `animated` is NO.
UIKIT_EXTERN void UIKitCorePrivateChatTapbackOverlayDismiss(UIViewController *overlay, BOOL animated)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(dismissChatTapbackOverlay(_:animated:));

NS_ASSUME_NONNULL_END

#endif
