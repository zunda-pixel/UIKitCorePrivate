#ifndef UIKitCorePrivateChatTapbackPicker_h
#define UIKitCorePrivateChatTapbackPicker_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// ChatKit's Tapback picker, as the accessory view that Messages attaches to the context menu of a balloon.
/// Return it from `contextMenuInteraction(_:accessoriesForMenuWith:)` of an interaction made by
/// `makeContextMenuInteractionWithAccessories(delegate:)`: UIKit and ChatKit then place it above the preview,
/// with its tail at the top corner of the balloon (`isFromMe` picks the side).
///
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
/// The picker is given a synthetic message: it never receives the text or the identifier of a real one.
/// Stickers and Genmoji are turned off.
/// Returns nil when ChatKit does not have the classes (checked on iOS 27.3).
UIKIT_EXTERN UIView * _Nullable UIKitCorePrivateChatTapbackPickerCreate(
  CGRect layoutBounds, BOOL isFromMe, NSArray<NSString *> *ownReactions,
  void (^onEmoji)(NSString *emoji),
  void (^onEmojiInputChange)(BOOL isActive),
  void (^onDismissRequest)(void)
) NS_SWIFT_UI_ACTOR
  NS_SWIFT_NAME(makeChatTapbackPicker(layoutBounds:isFromMe:ownReactions:onEmoji:onEmojiInputChange:onDismissRequest:));

NS_ASSUME_NONNULL_END

#endif
