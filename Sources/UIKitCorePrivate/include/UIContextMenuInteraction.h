#ifndef UIKitCorePrivateUIContextMenuInteraction_h
#define UIKitCorePrivateUIContextMenuInteraction_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, UIKitCorePrivateContextMenuLayout) {
  UIKitCorePrivateContextMenuLayoutAutomatic = 0,
} NS_SWIFT_NAME(ContextMenuLayout);

// The UIKit runtime class is _UIContextMenuStyle.
NS_SWIFT_NAME(ContextMenuStyle)
@protocol UIKitCorePrivateContextMenuStyle <NSObject>
@property (nonatomic) UIKitCorePrivateContextMenuLayout preferredLayout;
@property (nonatomic) BOOL shouldMenuOverlapSourcePreview;
// The space kept free between each edge of the container and the preview with its menu.
@property (nonatomic) UIEdgeInsets preferredEdgeInsets;
@end

UIKIT_EXTERN id<UIKitCorePrivateContextMenuStyle> UIKitCorePrivateContextMenuStyleCreate(void)
  NS_SWIFT_NAME(makeContextMenuStyle());

// Returns a copy of UIKit's default style (`+defaultStyle`) whose menu is attached to `menuAttachmentEdge` of the
// preview. With UIRectEdgeBottom the menu always opens below the preview, and the preview moves up when the menu
// does not fit below it. Unlike a style from UIKitCorePrivateContextMenuStyleCreate, the rest of the presentation
// stays as UIKit's default.
// UIKit's own setter throws "This SPI may only be used by approved processes!" in other processes, so the stored
// value is written directly. Checked on iOS 27.3 with UIRectEdgeTop and UIRectEdgeBottom.
// If a later OS renames the instance variable or drops `+defaultStyle`, this throws instead of returning a style.
UIKIT_EXTERN id<UIKitCorePrivateContextMenuStyle> UIKitCorePrivateContextMenuStyleCreateDefault(UIRectEdge menuAttachmentEdge)
  NS_SWIFT_NAME(makeDefaultContextMenuStyle(menuAttachmentEdge:));

UIKIT_EXTERN id UIKitCorePrivateMakeEmptyHighlightEffect(UITargetedPreview *preview)
  NS_SWIFT_NAME(makeEmptyContextMenuHighlightEffect(_:));

UIKIT_EXTERN void UIKitCorePrivateSetContextMenuPreviewOutline(UIView *view, UIBezierPath *outline)
  NS_SWIFT_NAME(setContextMenuPreviewOutline(_:outline:));

// Both methods are optional: implementing the style method makes UIKit use the returned style
// instead of its default one, so delegates that only need the highlight effect must omit it.
@protocol UIKitCorePrivateContextMenuInteractionDelegate <UIContextMenuInteractionDelegate>
@optional
- (id<UIKitCorePrivateContextMenuStyle>)_contextMenuInteraction:(UIContextMenuInteraction *)interaction
                                 styleForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration
  NS_SWIFT_NAME(contextMenuInteraction(_:styleForMenuWith:));
- (nullable id)_contextMenuInteraction:(UIContextMenuInteraction *)interaction
                          configuration:(UIContextMenuConfiguration *)configuration
    interactionEffectForTargetedPreview:(UITargetedPreview *)preview
  NS_SWIFT_NAME(contextMenuInteraction(_:configuration:interactionEffectFor:));
// Views shown around the preview while the menu is open (`_UIContextMenuAccessoryView`), such as the Tapback
// picker of Messages. UIKit asks for them only through an interaction made by
// UIKitCorePrivateContextMenuInteractionCreateWithAccessories.
- (NSArray<UIView *> *)_contextMenuInteraction:(UIContextMenuInteraction *)interaction
          accessoriesForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration
  NS_SWIFT_NAME(contextMenuInteraction(_:accessoriesForMenuWith:));
@end

// A context menu interaction that asks its delegate for accessory views.
// On iOS 27.3 a plain UIContextMenuInteraction did not call
// `_contextMenuInteraction:accessoriesForMenuWithConfiguration:` in a third-party app. This subclass answers
// UIKit's internal request for the accessory views from the delegate instead.
// If a later OS renames that request, the menu opens without the accessory views.
UIKIT_EXTERN UIContextMenuInteraction *UIKitCorePrivateContextMenuInteractionCreateWithAccessories(
  id<UIKitCorePrivateContextMenuInteractionDelegate> delegate
) NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(makeContextMenuInteractionWithAccessories(delegate:));

// Opens the menu of the interaction as a long press at `location` (in the coordinate space of its view) would.
UIKIT_EXTERN void UIKitCorePrivateContextMenuInteractionPresentMenu(UIContextMenuInteraction *interaction, CGPoint location)
  NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(presentContextMenu(_:at:));

NS_ASSUME_NONNULL_END

#endif
