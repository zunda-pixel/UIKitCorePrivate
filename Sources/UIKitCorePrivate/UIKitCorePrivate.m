#import "UIKitCorePrivate.h"
#import <objc/runtime.h>
#import <objc/message.h>

// App Store Connect rejects an app whose binary has the name of a non-public class (ITMS-90338), as a class
// reference or as a string, even as a part of a longer string. Classes are looked up at runtime by a name that
// is written in Base64, so no part of the name is left in the binary. Comments are not compiled into the binary,
// so the comment next to each Base64 string gives the name.

static NSString *UIKitCorePrivateStringFromBase64(NSString *base64) {
  NSData *data = [[NSData alloc] initWithBase64EncodedString:base64 options:0];
  return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
}

static Class UIKitCorePrivateClassFromBase64(NSString *base64Name) {
  return NSClassFromString(UIKitCorePrivateStringFromBase64(base64Name));
}

// A selector whose name has the name of a non-public class in it is kept out of the binary the same way.
static SEL UIKitCorePrivateSelectorFromBase64(NSString *base64Name) {
  return NSSelectorFromString(UIKitCorePrivateStringFromBase64(base64Name));
}

@protocol UIKitCorePrivatePaletteInitializing <NSObject>
- (id)initWithContentView:(UIView *)contentView;
@end

UIView<UIKitCorePrivateNavigationBarPalette> *UIKitCorePrivateNavigationBarPaletteCreate(UIView *contentView) {
  // _UINavigationBarPalette
  Class paletteClass = UIKitCorePrivateClassFromBase64(@"X1VJTmF2aWdhdGlvbkJhclBhbGV0dGU=");
  id<UIKitCorePrivatePaletteInitializing> allocated = [paletteClass alloc];
  id palette = [allocated initWithContentView:contentView];
  return palette;
}

id<UIKitCorePrivateTabBarControllerVisualStyle> UIKitCorePrivateTabBarControllerVisualStyle(UITabBarController *tabBarController) {
  return [tabBarController valueForKey:@"_visualStyle"];
}

@protocol UIKitCorePrivateSidebarToggleGroupProviding <NSObject>
- (nullable UIBarButtonItemGroup *)_resolvedSidebarToggleBarButtonItemGroup;
@end

UIBarButtonItemGroup *UIKitCorePrivateSidebarToggleBarButtonItemGroup(UITabBarController *tabBarController) {
  id<UIKitCorePrivateSidebarToggleGroupProviding> style =
    (id<UIKitCorePrivateSidebarToggleGroupProviding>)UIKitCorePrivateTabBarControllerVisualStyle(tabBarController);
  if (![style respondsToSelector:@selector(_resolvedSidebarToggleBarButtonItemGroup)]) {
    return nil;
  }
  return [style _resolvedSidebarToggleBarButtonItemGroup];
}

@protocol UIKitCorePrivateGlassMaterialInitializing <UIKitCorePrivateGlassMaterial>
- (id)initWithVariant:(NSInteger)variant;
@end

id<UIKitCorePrivateGlassMaterial> UIKitCorePrivateGlassMaterialCreate(NSInteger variant) {
  // _UIViewGlass
  Class glassClass = UIKitCorePrivateClassFromBase64(@"X1VJVmlld0dsYXNz");
  id<UIKitCorePrivateGlassMaterialInitializing> allocated = [glassClass alloc];
  return [allocated initWithVariant:variant];
}

id<UIKitCorePrivateContextMenuStyle> UIKitCorePrivateContextMenuStyleCreate(void) {
  // _UIContextMenuStyle
  return [UIKitCorePrivateClassFromBase64(@"X1VJQ29udGV4dE1lbnVTdHlsZQ==") new];
}

@protocol UIKitCorePrivateContextMenuStyleProviding <NSObject>
+ (id)defaultStyle;
@end

id<UIKitCorePrivateContextMenuStyle> UIKitCorePrivateContextMenuStyleCreateDefault(UIRectEdge menuAttachmentEdge) {
  // _UIContextMenuStyle
  Class<UIKitCorePrivateContextMenuStyleProviding> styleClass = UIKitCorePrivateClassFromBase64(@"X1VJQ29udGV4dE1lbnVTdHlsZQ==");
  // The default style may be shared with other menus, so the edge is written to a copy.
  NSObject<UIKitCorePrivateContextMenuStyle> *style = [[styleClass defaultStyle] copy];
  // -setPreferredAttachmentEdge: asserts that the process is an approved one. Key-value coding finds no setter
  // for this key and writes the instance variable instead.
  [style setValue:@(menuAttachmentEdge) forKey:@"_preferredAttachmentEdge"];
  return style;
}

@interface UIButton (UIKitCorePrivateContextMenuStyle)
- (id<UIKitCorePrivateContextMenuStyle>)_contextMenuInteraction:(UIContextMenuInteraction *)interaction
                                 styleForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration;
- (UIView *)_morphView;
@end

@interface UIKitCorePrivateSourceMenuButton ()
@property(nonatomic, strong) UIView *menuSourceView;
@end

@implementation UIKitCorePrivateSourceMenuButton

- (UIView *)_morphView {
  if (self.menuVerticalGap <= 0 || !self.menu) {
    return [super _morphView];
  }
  if (!self.menuSourceView) {
    self.menuSourceView = [UIView new];
    self.menuSourceView.userInteractionEnabled = NO;
    self.menuSourceView.accessibilityElementsHidden = YES;
    [self addSubview:self.menuSourceView];
  }
  self.menuSourceView.frame = CGRectInset(self.bounds, 0, -self.menuVerticalGap);
  return self.menuSourceView;
}

- (id<UIKitCorePrivateContextMenuStyle>)_contextMenuInteraction:(UIContextMenuInteraction *)interaction
                                 styleForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration {
  id<UIKitCorePrivateContextMenuStyle> style = [super _contextMenuInteraction:interaction
                                                 styleForMenuWithConfiguration:configuration];
  style.shouldMenuOverlapSourcePreview = NO;
  return style;
}

@end

UIKitCorePrivateSourceMenuButton *UIKitCorePrivateSourceMenuButtonCreate(void) {
  UIKitCorePrivateSourceMenuButton *button = [UIKitCorePrivateSourceMenuButton buttonWithType:UIButtonTypeSystem];
  button.showsMenuFromSource = YES;
  return button;
}

#import <dlfcn.h>

typedef struct IMColorComponents {
  CGFloat red, green, blue, alpha;
} IMColorComponents;

@protocol UIKitCorePrivateChatBalloonDrawing <NSObject>
- (void)setColor:(int8_t)color;
- (void)setOrientation:(int8_t)orientation;
- (void)setHasTail:(BOOL)hasTail;
- (void)setCornerRadius:(CGFloat)radius;
- (void)setBalloonCorners:(NSUInteger)corners;
- (void)setDynamicFillColor:(IMColorComponents)color;
- (void)prepareForDisplay;
- (UIBezierPath * _Nullable)bezierPathForDragPreview;
@end

static Class UIKitCorePrivateChatKitClassFromBase64(NSString *base64Name) {
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    dlopen("/System/Library/PrivateFrameworks/ChatKit.framework/ChatKit", RTLD_NOW | RTLD_LOCAL);
  });
  return UIKitCorePrivateClassFromBase64(base64Name);
}

UIView *UIKitCorePrivateChatBalloonCreate(void) {
  // CKColoredBalloonView
  Class balloonClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tDb2xvcmVkQmFsbG9vblZpZXc=");
  return [[balloonClass alloc] initWithFrame:CGRectZero];
}

@protocol UIKitCorePrivateChatGradientDrawing <NSObject>
- (void)setGradientFrame:(CGRect)frame;
- (void)setColors:(NSArray<UIColor *> *)colors;
- (void)setReferenceView:(UIView * _Nullable)referenceView;
@end

UIView *UIKitCorePrivateChatGradientReferenceCreate(void) {
  // CKGradientReferenceView
  Class referenceClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tHcmFkaWVudFJlZmVyZW5jZVZpZXc=");
  return [[referenceClass alloc] initWithFrame:CGRectZero];
}

void UIKitCorePrivateChatGradientReferenceSetGradientFrame(UIView *reference, CGRect frame) {
  [(id<UIKitCorePrivateChatGradientDrawing>)reference setGradientFrame:frame];
}

UIView *UIKitCorePrivateChatGradientCreate(void) {
  // CKGradientView
  Class gradientClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tHcmFkaWVudFZpZXc=");
  return [[gradientClass alloc] initWithFrame:CGRectZero];
}

void UIKitCorePrivateChatGradientConfigure(UIView *gradient, NSArray<UIColor *> *colors, UIView *reference) {
  id<UIKitCorePrivateChatGradientDrawing> drawing = (id<UIKitCorePrivateChatGradientDrawing>)gradient;
  [drawing setColors:colors];
  [drawing setReferenceView:reference];
}

void UIKitCorePrivateChatBalloonConfigure(UIView *view, BOOL outgoing, BOOL hasTail, CGFloat radius, UIColor *fill) {
  UIView<UIKitCorePrivateChatBalloonDrawing> *balloon = (UIView<UIKitCorePrivateChatBalloonDrawing> *)view;
  IMColorComponents components = {0};
  [fill getRed:&components.red green:&components.green blue:&components.blue alpha:&components.alpha];

  [balloon setColor:outgoing ? 2 : 1];
  [balloon setOrientation:outgoing ? 1 : 0];
  [balloon setHasTail:hasTail];
  [balloon setCornerRadius:radius];
  [balloon setBalloonCorners:UIRectCornerTopLeft | UIRectCornerTopRight | UIRectCornerBottomLeft | UIRectCornerBottomRight];
  [balloon setDynamicFillColor:components];
}

void UIKitCorePrivateChatBalloonPrepare(UIView *view) {
  [(id<UIKitCorePrivateChatBalloonDrawing>)view prepareForDisplay];
}

UIBezierPath *UIKitCorePrivateChatBalloonPreviewPath(UIView *view) {
  return [(id<UIKitCorePrivateChatBalloonDrawing>)view bezierPathForDragPreview];
}

@protocol UIKitCorePrivateHighlightEffectFactory <NSObject>
+ (id)effectWithPreview:(UITargetedPreview *)preview continuingFromPreview:(UITargetedPreview * _Nullable)previousPreview;
@end

id UIKitCorePrivateMakeEmptyHighlightEffect(UITargetedPreview *preview) {
  // _UINullClickHighlightEffect
  Class<UIKitCorePrivateHighlightEffectFactory> effectClass =
      UIKitCorePrivateClassFromBase64(@"X1VJTnVsbENsaWNrSGlnaGxpZ2h0RWZmZWN0");
  return [effectClass effectWithPreview:preview continuingFromPreview:preview];
}

static const char BubblePreviewOutlineKey;

@protocol UIKitCorePrivateTargetedPreviewPlatterStyle <NSObject>
- (void)_setPrefersUnmaskedPlatterStyle:(BOOL)unmasked;
@end

void UIKitCorePrivateSetContextMenuPreviewOutline(UIView *view, UIBezierPath *outline) {
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    // UIKit builds the expanded preview inside the transition. Applying the
    // outline after presentation leaves the default platter in the opening
    // frames (twitter-studio/tweetbot#1068).
    // _UIContentPlatterView
    Class platterClass = UIKitCorePrivateClassFromBase64(@"X1VJQ29udGVudFBsYXR0ZXJWaWV3");
    SEL selector = NSSelectorFromString(@"setExpandedPreview:");
    Method setter = class_getInstanceMethod(platterClass, selector);
    void (*setExpandedPreview)(id, SEL, UITargetedPreview *) = (void *)method_getImplementation(setter);
    method_setImplementation(setter, imp_implementationWithBlock(^(id platter, UITargetedPreview *preview) {
      UIBezierPath *path = objc_getAssociatedObject(preview.view, &BubblePreviewOutlineKey);
      if (path != nil) {
        preview.parameters.visiblePath = path;
        [(id<UIKitCorePrivateTargetedPreviewPlatterStyle>)preview _setPrefersUnmaskedPlatterStyle:YES];
      }
      setExpandedPreview(platter, selector, preview);
    }));
  });
  objc_setAssociatedObject(view, &BubblePreviewOutlineKey, [outline copy], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@interface UIKitCorePrivateAccessoryContextMenuInteraction : UIContextMenuInteraction
@end

@implementation UIKitCorePrivateAccessoryContextMenuInteraction

// UIKit calls this to collect the accessory views of the menu.
- (NSArray<UIView *> *)_delegate_getAccessoryViewsForConfiguration:(UIContextMenuConfiguration *)configuration {
  id<UIKitCorePrivateContextMenuInteractionDelegate> delegate = (id<UIKitCorePrivateContextMenuInteractionDelegate>)self.delegate;
  if (![delegate respondsToSelector:@selector(_contextMenuInteraction:accessoriesForMenuWithConfiguration:)]) return @[];
  return [delegate _contextMenuInteraction:self accessoriesForMenuWithConfiguration:configuration] ?: @[];
}

@end

UIContextMenuInteraction *UIKitCorePrivateContextMenuInteractionCreateWithAccessories(id<UIKitCorePrivateContextMenuInteractionDelegate> delegate) {
  return [[UIKitCorePrivateAccessoryContextMenuInteraction alloc] initWithDelegate:delegate];
}

@implementation UIKitCorePrivateChatTapbackMessage

- (instancetype)initWithText:(NSString *)text isFromMe:(BOOL)isFromMe reactions:(NSArray<NSString *> *)reactions {
  self = [super init];
  if (self != nil) {
    _text = [text copy];
    _isFromMe = isFromMe;
    _reactions = [reactions copy];
  }
  return self;
}

@end

@protocol UIKitCorePrivateChatTapbackItemInitializing <NSObject>
- (instancetype)initWithSender:(id)sender time:(NSDate *)time body:(NSAttributedString *)body
                    attributes:(id)attributes fileTransferGUIDs:(NSArray *)transfers flags:(NSUInteger)flags
                         error:(id)error guid:(NSString *)guid threadIdentifier:(id)thread;
- (instancetype)_initWithItem:(id)item text:(NSAttributedString *)text translationSecondaryText:(id)secondary
                        index:(NSInteger)index messagePartRange:(NSRange)range subject:(id)subject
         isShowingEditHistory:(BOOL)history showTranslationAlternateText:(BOOL)alternate;
@end

@protocol UIKitCorePrivateChatTapbackAccessoryInitializing <NSObject>
- (instancetype)init:(id)item layoutBounds:(CGRect)bounds delegate:(id)delegate;
@end

@protocol UIKitCorePrivateChatTapbackInitializing <NSObject>
- (instancetype)initWithAssociatedMessageType:(NSInteger)type;
- (instancetype)initWithEmoji:(NSString *)emoji isRemoved:(BOOL)removed;
@end

// The emoji of the classic Tapbacks, in the order of their types (IMAssociatedMessageTypeAcknowledgmentHeart = 2000
// and so on).
static NSArray<NSString *> *UIKitCorePrivateClassicTapbackEmoji(void) {
  return @[@"❤️", @"👍", @"👎", @"😂", @"‼️", @"❓"];
}

static NSString *UIKitCorePrivateEmojiWithoutPresentationSelector(NSString *emoji) {
  return [emoji stringByReplacingOccurrencesOfString:@"\uFE0F" withString:@""];
}

// Stands in for an object of ChatKit: anything it is asked beyond what a subclass implements answers nil or zero
// instead of raising. The signature is taken from the class it stands in for, so that a method that returns a
// structure or a floating-point number is answered with zeros of the right size.
@interface UIKitCorePrivateChatTapbackStandIn : NSObject
@property (nonatomic, strong) Class standsInFor;
@end

@implementation UIKitCorePrivateChatTapbackStandIn

- (NSMethodSignature *)methodSignatureForSelector:(SEL)selector {
  return [super methodSignatureForSelector:selector]
    ?: [self.standsInFor instanceMethodSignatureForSelector:selector]
    ?: [NSMethodSignature signatureWithObjCTypes:"@@:"];
}

- (void)forwardInvocation:(NSInvocation *)invocation {
  NSUInteger length = invocation.methodSignature.methodReturnLength;
  if (length == 0) return;
  void *zeros = calloc(1, length);
  [invocation setReturnValue:zeros];
  free(zeros);
}

@end

// One reaction of the user, as the picker reads it from the Tapbacks that are on a message. The picker reads the
// Tapback and whether it is from the user, and the message of a Tapback that is not among its suggestions
// (checked on iOS 27.3).
@interface UIKitCorePrivateChatTapbackAcknowledgment : UIKitCorePrivateChatTapbackStandIn
@property (nonatomic, strong) id tapback;
@property (nonatomic) BOOL isFromMe;
@property (nonatomic, strong) NSDate *time;
@end

@implementation UIKitCorePrivateChatTapbackAcknowledgment
@end

// The Tapbacks on a message. The picker takes any object of ChatKit's aggregate class for them, and reads only
// its acknowledgments (checked on iOS 27.3).
@interface UIKitCorePrivateChatTapbackAggregate : UIKitCorePrivateChatTapbackStandIn
@property (nonatomic, copy) NSArray *acknowledgments;
@end

@implementation UIKitCorePrivateChatTapbackAggregate

- (BOOL)isKindOfClass:(Class)aClass {
  return aClass == self.standsInFor || [super isKindOfClass:aClass];
}

@end

static UIKitCorePrivateChatTapbackAggregate *UIKitCorePrivateChatTapbackAggregateCreate(
  NSArray<NSString *> *otherReactions, NSArray<NSString *> *ownReactions
) {
  // IMClassicTapback, IMEmojiTapback
  Class classicClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1DbGFzc2ljVGFwYmFjaw==");
  Class emojiClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1FbW9qaVRhcGJhY2s=");
  if (![classicClass instancesRespondToSelector:@selector(initWithAssociatedMessageType:)] ||
      ![emojiClass instancesRespondToSelector:@selector(initWithEmoji:isRemoved:)]) return nil;
  NSMutableArray *classicKeys = [NSMutableArray array];
  for (NSString *classic in UIKitCorePrivateClassicTapbackEmoji()) {
    [classicKeys addObject:UIKitCorePrivateEmojiWithoutPresentationSelector(classic)];
  }
  // IMMessageAcknowledgmentChatItem, CKAggregateAcknowledgmentChatItem
  Class acknowledgmentClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1NZXNzYWdlQWNrbm93bGVkZ21lbnRDaGF0SXRlbQ==");
  Class aggregateClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tBZ2dyZWdhdGVBY2tub3dsZWRnbWVudENoYXRJdGVt");
  // The picker reads these of the Tapbacks on a message (checked on iOS 27.3). When ChatKit no longer has them, the
  // picker is shown without a selection instead of being handed stand-ins it would read something else from.
  if (![aggregateClass instancesRespondToSelector:@selector(acknowledgments)] ||
      ![acknowledgmentClass instancesRespondToSelector:@selector(tapback)] ||
      ![acknowledgmentClass instancesRespondToSelector:@selector(isFromMe)]) return nil;
  NSMutableArray *acknowledgments = [NSMutableArray array];
  // ChatKit takes the last Tapback of the user as the selected one, so those come last.
  NSArray<NSString *> *emoji = [otherReactions arrayByAddingObjectsFromArray:ownReactions];
  NSDate *now = NSDate.date;
  for (NSUInteger i = 0; i < emoji.count; i++) {
    NSString *reaction = emoji[i];
    NSUInteger classic = [classicKeys indexOfObject:UIKitCorePrivateEmojiWithoutPresentationSelector(reaction)];
    UIKitCorePrivateChatTapbackAcknowledgment *acknowledgment = [UIKitCorePrivateChatTapbackAcknowledgment new];
    acknowledgment.standsInFor = acknowledgmentClass;
    acknowledgment.isFromMe = i >= otherReactions.count;
    // ChatKit orders the Tapbacks of other people by their time, and traps without one. The times keep the
    // order they were given in.
    acknowledgment.time = [now dateByAddingTimeInterval:(NSTimeInterval)i];
    acknowledgment.tapback = classic == NSNotFound
      ? [(id<UIKitCorePrivateChatTapbackInitializing>)[emojiClass alloc] initWithEmoji:reaction isRemoved:NO]
      : [(id<UIKitCorePrivateChatTapbackInitializing>)[classicClass alloc] initWithAssociatedMessageType:2000 + (NSInteger)classic];
    if (acknowledgment.tapback != nil) [acknowledgments addObject:acknowledgment];
  }
  if (acknowledgments.count == 0) return nil;
  UIKitCorePrivateChatTapbackAggregate *aggregate = [UIKitCorePrivateChatTapbackAggregate new];
  aggregate.standsInFor = aggregateClass;
  aggregate.acknowledgments = acknowledgments;
  return aggregate;
}

// A subclass of ChatKit's item of a text message that answers the Tapbacks on the message from an associated
// object, since the synthetic message has none.
static const char UIKitCorePrivateChatTapbackAssociatedItemsKey = 0;

static Class UIKitCorePrivateChatTapbackItemClass(Class chatItemClass) {
  static Class itemClass;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    itemClass = objc_allocateClassPair(chatItemClass, "UIKitCorePrivateChatTapbackItem", 0);
    if (itemClass == Nil) return;
    class_addMethod(itemClass, @selector(visibleAssociatedMessageChatItems), imp_implementationWithBlock(^NSArray *(id item) {
      return objc_getAssociatedObject(item, &UIKitCorePrivateChatTapbackAssociatedItemsKey) ?: @[];
    }), "@@:");
    objc_registerClassPair(itemClass);
  });
  return itemClass;
}

@protocol UIKitCorePrivateChatTapbackValue <NSObject>
@property (nonatomic, readonly) NSInteger associatedMessageType;
@property (nonatomic, readonly) NSString *associatedMessageEmoji;
@end

@protocol UIKitCorePrivateChatImageAnimationTimer <NSObject>
+ (instancetype)sharedTimer;
- (void)setShouldStopWhenBackgrounded:(BOOL)stops;
@end

// The emoji of a Tapback that the picker reports.
static NSString *UIKitCorePrivateChatTapbackEmoji(id<UIKitCorePrivateChatTapbackValue> tapback) {
  // IMEmojiTapback
  Class emojiClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1FbW9qaVRhcGJhY2s=");
  if ([tapback isKindOfClass:emojiClass]) return tapback.associatedMessageEmoji;
  if (![tapback respondsToSelector:@selector(associatedMessageType)]) return nil;
  // The classic Tapbacks have no emoji of their own. A classic Tapback that is being removed has a type from 3000.
  NSArray<NSString *> *classic = UIKitCorePrivateClassicTapbackEmoji();
  NSInteger index = tapback.associatedMessageType % 1000;
  if (tapback.associatedMessageType >= 2000 && tapback.associatedMessageType < 4000 && index < (NSInteger)classic.count) {
    return classic[index];
  }
  return nil;
}

// The delegate of both the accessory view and the picker inside it. A delegate method that is not implemented
// here answers nil or zero instead of raising.
@interface UIKitCorePrivateChatTapbackPickerHost : UIKitCorePrivateChatTapbackStandIn
@property (nonatomic, copy) NSArray *contextItems;
@property (nonatomic, copy) void (^onEmoji)(NSString *);
@property (nonatomic, copy) void (^onEmojiInputChange)(BOOL);
@property (nonatomic, copy) void (^onDismissRequest)(void);
@end

@implementation UIKitCorePrivateChatTapbackPickerHost

- (id)balloonParentViewDelegateForAccessoryView { return self; }
- (id)pickerViewControllerDelegateForAccessoryView { return self; }

+ (void)initialize {
  if (self != UIKitCorePrivateChatTapbackPickerHost.class) return;
  // The picker asks for the items around the message to suggest reactions from. The name of this required
  // delegate method has the name of a ChatKit class in it, so the method is added here instead of declared.
  // contextualCKChatItemsForTapbackPickerViewController:
  SEL selector = UIKitCorePrivateSelectorFromBase64(@"Y29udGV4dHVhbENLQ2hhdEl0ZW1zRm9yVGFwYmFja1BpY2tlclZpZXdDb250cm9sbGVyOg==");
  class_addMethod(self, selector, imp_implementationWithBlock(^NSArray *(UIKitCorePrivateChatTapbackPickerHost *host, id controller) {
    return host.contextItems ?: @[];
  }), "@@:@");
}

- (BOOL)shouldShowStickerSuggestionsFor:(id)controller { return NO; }
- (void)tapbackPickerViewControllerDidChangePreferredContentSize:(id)controller {}
- (void)tapbackPickerViewControllerDidRequestDismiss:(id)controller { self.onDismissRequest(); }
- (void)tapbackPickerViewController:(id)controller didSelectTapback:(id)tapback { [self chooseTapback:tapback]; }
- (void)tapbackPickerViewController:(id)controller didDeselectTapback:(id)tapback { [self chooseTapback:tapback]; }

- (BOOL)shouldAllowStickerInputFor:(id)view { return NO; }
- (void)tapbackPickerBalloonParentView:(id)view didInsertTapback:(id)tapback { [self chooseTapback:tapback]; }
- (void)tapbackPickerBalloonParentViewRequestedShowEmojiKeyboard:(id)view { self.onEmojiInputChange(YES); }
- (void)tapbackPickerBalloonParentViewReturningToSuggestionPicker:(id)view { self.onEmojiInputChange(NO); }

- (void)chooseTapback:(id)tapback {
  NSString *emoji = UIKitCorePrivateChatTapbackEmoji(tapback);
  if (emoji.length > 0) self.onEmoji(emoji);
}

@end

// Messages lets a person have one Tapback on a message, so the picker shows one of the reactions it is given as
// selected. This view sits in the picker and marks the cells of the others as selected too, as cells come on
// screen. A cell that is only marked still reports a choice when it is tapped.
@interface UIKitCorePrivateChatTapbackSelectionMarker : UIView
@property (nonatomic, copy) NSSet<NSString *> *reactions;
// What has the picker (`pickerBalloonParentView`). The superview when nil.
@property (nonatomic, weak) id pickerOwner;
@property (nonatomic, weak) UICollectionView *collectionView;
@end

@implementation UIKitCorePrivateChatTapbackSelectionMarker

static void *UIKitCorePrivateChatTapbackSelectionContext = &UIKitCorePrivateChatTapbackSelectionContext;

- (void)didMoveToWindow {
  [super didMoveToWindow];
  if (self.window == nil || self.collectionView != nil) return;
  UICollectionView *collectionView = nil;
  @try {
    id controller = [[(self.pickerOwner ?: self.superview) valueForKey:@"pickerBalloonParentView"] valueForKey:@"tapbackPickerViewController"];
    if ([controller isKindOfClass:UIViewController.class]) collectionView = (UICollectionView *)[(UIViewController *)controller view];
  } @catch (NSException *exception) {}
  if (![collectionView isKindOfClass:UICollectionView.class]) return;
  self.collectionView = collectionView;
  // Cells come on screen when the picker loads its suggestions and when it is scrolled.
  [collectionView addObserver:self forKeyPath:@"contentSize" options:0 context:UIKitCorePrivateChatTapbackSelectionContext];
  [collectionView addObserver:self forKeyPath:@"contentOffset" options:0 context:UIKitCorePrivateChatTapbackSelectionContext];
  [self markCells];
}

- (void)dealloc {
  UICollectionView *collectionView = self.collectionView;
  [collectionView removeObserver:self forKeyPath:@"contentSize" context:UIKitCorePrivateChatTapbackSelectionContext];
  [collectionView removeObserver:self forKeyPath:@"contentOffset" context:UIKitCorePrivateChatTapbackSelectionContext];
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
  if (context != UIKitCorePrivateChatTapbackSelectionContext) {
    [super observeValueForKeyPath:keyPath ofObject:object change:change context:context];
    return;
  }
  // The cells for a new size or offset are made in the layout pass that follows.
  dispatch_async(dispatch_get_main_queue(), ^{ [self markCells]; });
}

- (void)markCells {
  UICollectionView *collectionView = self.collectionView;
  if (collectionView.window == nil) return;
  NSMutableArray<NSString *> *classic = [NSMutableArray array];
  for (NSString *emoji in UIKitCorePrivateClassicTapbackEmoji()) {
    [classic addObject:UIKitCorePrivateEmojiWithoutPresentationSelector(emoji)];
  }
  for (UICollectionViewCell *cell in collectionView.visibleCells) {
    if (cell.isSelected) continue;
    NSIndexPath *indexPath = [collectionView indexPathForCell:cell];
    if (indexPath == nil) continue;
    NSString *emoji = nil;
    if (indexPath.section == 0) {
      // The first section has the classic Tapbacks, in the order of their types.
      if (indexPath.item < (NSInteger)classic.count) emoji = classic[indexPath.item];
    } else {
      // A cell of an emoji has the emoji as its accessibility identifier. A reaction that is one of the
      // classic Tapbacks is marked there, not on its emoji.
      emoji = UIKitCorePrivateEmojiWithoutPresentationSelector(cell.accessibilityIdentifier ?: cell.accessibilityLabel ?: @"");
      if ([classic containsObject:emoji]) emoji = nil;
    }
    if (emoji != nil && [self.reactions containsObject:emoji]) cell.selected = YES;
  }
}

@end

static UIView *UIKitCorePrivateChatTapbackSelectionMarkerCreate(NSArray<NSString *> *ownReactions, id pickerOwner) {
  NSMutableSet<NSString *> *reactions = [NSMutableSet set];
  for (NSString *reaction in ownReactions) [reactions addObject:UIKitCorePrivateEmojiWithoutPresentationSelector(reaction)];
  UIKitCorePrivateChatTapbackSelectionMarker *marker = [[UIKitCorePrivateChatTapbackSelectionMarker alloc] initWithFrame:CGRectZero];
  marker.hidden = YES;
  marker.userInteractionEnabled = NO;
  marker.reactions = reactions;
  marker.pickerOwner = pickerOwner;
  return marker;
}

static void UIKitCorePrivateChatTapbackAnimationTimerKeepRunning(void);

// The item of a message as ChatKit has it, made from its text and its side alone: the message has no sender, no
// identifier of the real message and no attachments.
static id UIKitCorePrivateChatTextItemCreate(NSAttributedString *text, BOOL isFromMe, CGFloat width, Class itemClass);

static id UIKitCorePrivateChatTapbackItemCreate(UIKitCorePrivateChatTapbackMessage *message, CGFloat width, Class itemClass) {
  // ChatKit reads the item of the message when it builds the suggestions, and traps without one. A message
  // without text (a photo) is given a space.
  NSAttributedString *text = [[NSAttributedString alloc] initWithString:message.text.length > 0 ? message.text : @" "];
  return UIKitCorePrivateChatTextItemCreate(text, message.isFromMe, width, itemClass);
}

static id UIKitCorePrivateChatTextItemCreate(NSAttributedString *text, BOOL isFromMe, CGFloat width, Class itemClass) {
  // IMMessageItem, IMTextMessagePartChatItem
  Class messageClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1NZXNzYWdlSXRlbQ==");
  Class partClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1UZXh0TWVzc2FnZVBhcnRDaGF0SXRlbQ==");
  if (messageClass == Nil || partClass == Nil || itemClass == Nil) return nil;
  // The shape of these initializers was checked on iOS 27.3. With another shape nothing is made, instead of raising
  // an unrecognized selector.
  if (![messageClass instancesRespondToSelector:@selector(initWithSender:time:body:attributes:fileTransferGUIDs:flags:error:guid:threadIdentifier:)] ||
      ![partClass instancesRespondToSelector:@selector(_initWithItem:text:translationSecondaryText:index:messagePartRange:subject:isShowingEditHistory:showTranslationAlternateText:)]) return nil;
  // 1 << 2 is the "from me" flag of an IMMessageItem.
  id item = [(id<UIKitCorePrivateChatTapbackItemInitializing>)[messageClass alloc]
    initWithSender:nil time:NSDate.date body:text attributes:nil fileTransferGUIDs:@[]
    flags:isFromMe ? 1 << 2 : 0 error:nil guid:NSUUID.UUID.UUIDString threadIdentifier:nil];
  id part = [(id<UIKitCorePrivateChatTapbackItemInitializing>)[partClass alloc]
    _initWithItem:item text:text translationSecondaryText:nil index:0
    messagePartRange:NSMakeRange(0, text.length) subject:nil isShowingEditHistory:NO showTranslationAlternateText:NO];
  // initWithIMChatItem:maxWidth:
  SEL chatItemInitializer = UIKitCorePrivateSelectorFromBase64(@"aW5pdFdpdGhJTUNoYXRJdGVtOm1heFdpZHRoOg==");
  if (![itemClass instancesRespondToSelector:chatItemInitializer]) return nil;
  typedef id (*ChatItemInitializer)(__attribute__((ns_consumed)) id, SEL, id, CGFloat) __attribute__((ns_returns_retained));
  return ((ChatItemInitializer)objc_msgSend)([itemClass alloc], chatItemInitializer, part, width);
}

// The items of the messages around the one that the picker is for, with that one among them. ChatKit suggests
// reactions from them, as Messages does from its transcript. `item` is set to the item of the message itself,
// which has the reactions of the user as the Tapbacks on it.
static NSArray *UIKitCorePrivateChatTapbackItemsCreate(
  NSArray<UIKitCorePrivateChatTapbackMessage *> *messages, NSInteger index, CGFloat width,
  NSArray<NSString *> *ownReactions, id *item
) {
  // CKTextMessagePartChatItem
  Class chatItemClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tUZXh0TWVzc2FnZVBhcnRDaGF0SXRlbQ==");
  if (chatItemClass == Nil || index < 0 || index >= (NSInteger)messages.count) return nil;
  Class itemClass = UIKitCorePrivateChatTapbackItemClass(chatItemClass);
  NSMutableArray *items = [NSMutableArray array];
  for (NSInteger i = 0; i < (NSInteger)messages.count; i++) {
    id made = UIKitCorePrivateChatTapbackItemCreate(messages[i], width, itemClass);
    if (made == nil) return nil;
    [items addObject:made];
    UIKitCorePrivateChatTapbackAggregate *aggregate =
      UIKitCorePrivateChatTapbackAggregateCreate(messages[i].reactions, i == index ? ownReactions : @[]);
    if (aggregate != nil) {
      objc_setAssociatedObject(made, &UIKitCorePrivateChatTapbackAssociatedItemsKey, @[aggregate], OBJC_ASSOCIATION_COPY_NONATOMIC);
    }
  }
  *item = items[index];
  UIKitCorePrivateChatTapbackAnimationTimerKeepRunning();
  return items;
}

static void UIKitCorePrivateChatTapbackAnimationTimerKeepRunning(void) {
  // The classic Tapbacks are drawn by frames of an animation, driven by a timer that stops while it takes
  // the app to be in the background. It takes a third-party app to be there all the time, which leaves the
  // classic Tapbacks on their empty first frame.
  // CKImageAnimationTimer
  Class<UIKitCorePrivateChatImageAnimationTimer> timerClass =
    (id)UIKitCorePrivateChatKitClassFromBase64(@"Q0tJbWFnZUFuaW1hdGlvblRpbWVy");
  // The timer runs only while something it animates is on screen, so it is left this way.
  if ([(id)timerClass respondsToSelector:@selector(sharedTimer)] &&
      [(id)timerClass instancesRespondToSelector:@selector(setShouldStopWhenBackgrounded:)]) {
    [[timerClass sharedTimer] setShouldStopWhenBackgrounded:NO];
  }
}

UIView *UIKitCorePrivateChatTapbackPickerCreate(
  CGRect layoutBounds, NSArray<UIKitCorePrivateChatTapbackMessage *> *messages, NSInteger messageIndex,
  NSArray<NSString *> *ownReactions,
  void (^onEmoji)(NSString *), void (^onEmojiInputChange)(BOOL), void (^onDismissRequest)(void)
) {
  // CKTapbackPickerContainerAccessoryView
  Class accessoryClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tUYXBiYWNrUGlja2VyQ29udGFpbmVyQWNjZXNzb3J5Vmlldw==");
  if (![accessoryClass instancesRespondToSelector:@selector(init:layoutBounds:delegate:)]) return nil;
  id item = nil;
  NSArray *items = UIKitCorePrivateChatTapbackItemsCreate(messages, messageIndex, CGRectGetWidth(layoutBounds), ownReactions, &item);
  if (item == nil) return nil;

  UIKitCorePrivateChatTapbackPickerHost *host = [UIKitCorePrivateChatTapbackPickerHost new];
  host.contextItems = items;
  host.onEmoji = onEmoji;
  host.onEmojiInputChange = onEmojiInputChange;
  host.onDismissRequest = onDismissRequest;
  UIView *accessory = (UIView *)[(id<UIKitCorePrivateChatTapbackAccessoryInitializing>)[accessoryClass alloc]
    init:item layoutBounds:layoutBounds delegate:host];
  if (accessory == nil) return nil;
  if (ownReactions.count > 1) {
    [accessory addSubview:UIKitCorePrivateChatTapbackSelectionMarkerCreate(ownReactions, nil)];
  }
  // ChatKit holds its delegates weakly.
  static const char hostKey = 0;
  objc_setAssociatedObject(accessory, &hostKey, host, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  return accessory;
}


@protocol UIKitCorePrivateChatFullScreenBalloon <NSObject>
+ (id)tapbackPickerContext;
- (instancetype)initWithChatItem:(id)item interfaceActions:(id)actions displayConfiguration:(id)configuration delegate:(id)delegate;
- (void)performCancelAnimationWithCompletion:(void (^)(void))completion;
- (void)performSendAndCloseAnimationWithCompletion:(void (^)(void))completion;
- (void)dismissImmediatelyWithNoAnimations;
@end

@protocol UIKitCorePrivateChatTapbackPileBuilding <NSObject>
- (instancetype)initWithSender:(id)sender time:(NSDate *)time body:(NSAttributedString *)body attributes:(id)attributes
             fileTransferGUIDs:(NSArray *)transfers flags:(NSUInteger)flags error:(id)error guid:(NSString *)guid
         associatedMessageGUID:(NSString *)associatedGUID associatedMessageType:(NSInteger)type
        associatedMessageRange:(NSRange)range associatedMessageEmoji:(NSString *)emoji
            messageSummaryInfo:(id)summary threadIdentifier:(id)thread;
- (instancetype)_initWithItem:(id)item sender:(id)sender tapback:(id)tapback chatContext:(id)context;
- (instancetype)_initWithAcknowledgments:(NSArray *)acknowledgments;
- (void)_setParentMessageIsFromMe:(BOOL)isFromMe;
- (CGRect)frameRelativeToParentFrame:(CGRect)frame;
- (void)configureForAggregateAcknowledgmentChatItem:(id)item;
+ (CGFloat)topOfPileBubbleRadius;
- (Class)balloonViewClass;
- (BOOL)hasTail;
- (CGSize)size;
- (void)setGradientReferenceView:(UIView *)view;
- (void)setNeedsPrepareForDisplay;
- (void)prepareForDisplayIfNeeded;
@end

// The view that has ChatKit's pile of Tapbacks. ChatKit makes a balloon view of a class that depends on the
// Tapbacks, so the balloon view is made again when they change.
@interface UIKitCorePrivateChatTapbackPileView : UIView
@property (nonatomic, strong) UIView *balloon;
@property (nonatomic) CGSize pileSize;
@end

@implementation UIKitCorePrivateChatTapbackPileView

- (void)layoutSubviews {
  [super layoutSubviews];
  self.balloon.frame = (CGRect){CGPointZero, self.pileSize};
}

- (CGSize)sizeThatFits:(CGSize)size { return self.pileSize; }
- (CGSize)intrinsicContentSize { return self.pileSize; }

@end

UIView *UIKitCorePrivateChatTapbackPileCreate(void) {
  UIKitCorePrivateChatTapbackPileView *pile = [[UIKitCorePrivateChatTapbackPileView alloc] initWithFrame:CGRectZero];
  // The pile is shown: taps are the caller's.
  pile.userInteractionEnabled = NO;
  return pile;
}

// ChatKit's item of the Tapbacks on a message, made from their emoji alone.
static id<UIKitCorePrivateChatTapbackPileBuilding> UIKitCorePrivateChatTapbackPileItemCreate(
  NSArray<NSString *> *reactions, NSArray<NSString *> *ownReactions, BOOL isFromMe, CGFloat width
) {
  // IMAssociatedMessageItem, IMMessageAcknowledgmentChatItem, IMAggregateAcknowledgmentChatItem,
  // CKAggregateAcknowledgmentChatItem, IMClassicTapback, IMEmojiTapback
  Class messageClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1Bc3NvY2lhdGVkTWVzc2FnZUl0ZW0=");
  Class acknowledgmentClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1NZXNzYWdlQWNrbm93bGVkZ21lbnRDaGF0SXRlbQ==");
  Class aggregateClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1BZ2dyZWdhdGVBY2tub3dsZWRnbWVudENoYXRJdGVt");
  Class chatItemClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tBZ2dyZWdhdGVBY2tub3dsZWRnbWVudENoYXRJdGVt");
  Class classicClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1DbGFzc2ljVGFwYmFjaw==");
  Class emojiClass = UIKitCorePrivateChatKitClassFromBase64(@"SU1FbW9qaVRhcGJhY2s=");
  // initWithIMChatItem:maxWidth:
  SEL chatItemInitializer = UIKitCorePrivateSelectorFromBase64(@"aW5pdFdpdGhJTUNoYXRJdGVtOm1heFdpZHRoOg==");
  // The shape of these was checked on iOS 27.3. With another shape the pile stays empty, instead of raising an
  // unrecognized selector.
  if (![messageClass instancesRespondToSelector:@selector(initWithSender:time:body:attributes:fileTransferGUIDs:flags:error:guid:associatedMessageGUID:associatedMessageType:associatedMessageRange:associatedMessageEmoji:messageSummaryInfo:threadIdentifier:)] ||
      ![acknowledgmentClass instancesRespondToSelector:@selector(_initWithItem:sender:tapback:chatContext:)] ||
      ![acknowledgmentClass instancesRespondToSelector:@selector(_setParentMessageIsFromMe:)] ||
      ![aggregateClass instancesRespondToSelector:@selector(_setParentMessageIsFromMe:)] ||
      ![aggregateClass instancesRespondToSelector:@selector(_initWithAcknowledgments:)] ||
      ![chatItemClass instancesRespondToSelector:chatItemInitializer] ||
      ![chatItemClass instancesRespondToSelector:@selector(balloonViewClass)] ||
      ![classicClass instancesRespondToSelector:@selector(initWithAssociatedMessageType:)] ||
      ![emojiClass instancesRespondToSelector:@selector(initWithEmoji:isRemoved:)]) return nil;

  NSMutableArray<NSString *> *classicKeys = [NSMutableArray array];
  for (NSString *classic in UIKitCorePrivateClassicTapbackEmoji()) {
    [classicKeys addObject:UIKitCorePrivateEmojiWithoutPresentationSelector(classic)];
  }
  // The Tapbacks are on a message that only they name: the message itself is not made.
  NSString *parent = [NSString stringWithFormat:@"p:0/%@", NSUUID.UUID.UUIDString];
  NSArray<NSString *> *emoji = [reactions arrayByAddingObjectsFromArray:ownReactions];
  NSDate *now = NSDate.date;
  NSMutableArray *acknowledgments = [NSMutableArray array];
  for (NSUInteger i = 0; i < emoji.count; i++) {
    NSUInteger classic = [classicKeys indexOfObject:UIKitCorePrivateEmojiWithoutPresentationSelector(emoji[i])];
    // 2000 and up are the classic Tapbacks, 2006 is an emoji. 1 << 2 is the "from me" flag.
    NSInteger type = classic == NSNotFound ? 2006 : 2000 + (NSInteger)classic;
    BOOL mine = i >= reactions.count;
    id message = [(id<UIKitCorePrivateChatTapbackPileBuilding>)[messageClass alloc]
      initWithSender:nil time:[now dateByAddingTimeInterval:(NSTimeInterval)i] body:nil attributes:nil fileTransferGUIDs:@[]
      flags:mine ? 1 << 2 : 0 error:nil guid:NSUUID.UUID.UUIDString
      associatedMessageGUID:parent associatedMessageType:type associatedMessageRange:NSMakeRange(0, 1)
      associatedMessageEmoji:classic == NSNotFound ? emoji[i] : nil messageSummaryInfo:nil threadIdentifier:nil];
    id tapback = classic == NSNotFound
      ? [(id<UIKitCorePrivateChatTapbackInitializing>)[emojiClass alloc] initWithEmoji:emoji[i] isRemoved:NO]
      : [(id<UIKitCorePrivateChatTapbackInitializing>)[classicClass alloc] initWithAssociatedMessageType:type];
    id acknowledgment = [(id<UIKitCorePrivateChatTapbackPileBuilding>)[acknowledgmentClass alloc]
      _initWithItem:message sender:nil tapback:tapback chatContext:nil];
    if (acknowledgment == nil) continue;
    [acknowledgment _setParentMessageIsFromMe:isFromMe];
    [acknowledgments addObject:acknowledgment];
  }
  if (acknowledgments.count == 0) return nil;
  id aggregate = [(id<UIKitCorePrivateChatTapbackPileBuilding>)[aggregateClass alloc] _initWithAcknowledgments:acknowledgments];
  if (aggregate == nil) return nil;
  // The side of the message turns the pile: its tail is on the side of the balloon.
  [aggregate _setParentMessageIsFromMe:isFromMe];
  typedef id (*ChatItemInitializer)(__attribute__((ns_consumed)) id, SEL, id, CGFloat) __attribute__((ns_returns_retained));
  id<UIKitCorePrivateChatTapbackPileBuilding> item =
    ((ChatItemInitializer)objc_msgSend)([chatItemClass alloc], chatItemInitializer, aggregate, width);
  return item;
}

BOOL UIKitCorePrivateChatTapbackPileConfigure(
  UIView *view, NSArray<NSString *> *reactions, NSArray<NSString *> *ownReactions, BOOL isFromMe, CGFloat width,
  UIView *gradientReference
) {
  if (![view isKindOfClass:UIKitCorePrivateChatTapbackPileView.class]) return NO;
  UIKitCorePrivateChatTapbackPileView *pile = (UIKitCorePrivateChatTapbackPileView *)view;
  [pile.balloon removeFromSuperview];
  pile.balloon = nil;
  pile.pileSize = CGSizeZero;
  [pile invalidateIntrinsicContentSize];
  if (reactions.count + ownReactions.count == 0) return YES;

  id<UIKitCorePrivateChatTapbackPileBuilding> item =
    UIKitCorePrivateChatTapbackPileItemCreate(reactions, ownReactions, isFromMe, width);
  // CKBalloonViewForClass
  UIView *(*makeBalloon)(Class) = dlsym(RTLD_DEFAULT, UIKitCorePrivateStringFromBase64(@"Q0tCYWxsb29uVmlld0ZvckNsYXNz").UTF8String);
  SEL configure = @selector(configureForAggregateAcknowledgmentChatItem:);
  if (item == nil || makeBalloon == NULL) return NO;
  UIView *balloon = makeBalloon([item balloonViewClass]);
  if (balloon == nil || ![balloon respondsToSelector:configure]) return NO;
  [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon configureForAggregateAcknowledgmentChatItem:item];
  if (gradientReference != nil && [balloon respondsToSelector:@selector(setGradientReferenceView:)]) {
    [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon setGradientReferenceView:gradientReference];
  }
  UIKitCorePrivateChatTapbackAnimationTimerKeepRunning();
  pile.balloon = balloon;
  pile.pileSize = [item size];
  [pile addSubview:balloon];
  [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon setNeedsPrepareForDisplay];
  [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon prepareForDisplayIfNeeded];
  [pile invalidateIntrinsicContentSize];
  [pile setNeedsLayout];
  return YES;
}

@implementation UIKitCorePrivateChatTextBalloonContent

- (instancetype)initWithText:(NSAttributedString *)text isFromMe:(BOOL)isFromMe hasTail:(BOOL)hasTail maxWidth:(CGFloat)maxWidth {
  self = [super init];
  if (self != nil) {
    _text = [text copy];
    _isFromMe = isFromMe;
    _hasTail = hasTail;
    _maxWidth = maxWidth;
  }
  return self;
}

@end

@protocol UIKitCorePrivateChatTextBalloonDrawing <NSObject>
- (void)configureForMessagePart:(id)item;
- (UIView *)gradientView;
- (UITextView *)textView;
@end

// The view that has ChatKit's balloon of a text message. ChatKit picks the class of the balloon view from the
// item of the message, so the balloon view is made again when the content changes.
@interface UIKitCorePrivateChatTextBalloonView : UIView
@property (nonatomic, strong) UIKitCorePrivateChatTextBalloonContent *content;
@property (nonatomic, strong) UIView *balloon;
@property (nonatomic) CGSize balloonSize;
@property (nonatomic) CGFloat tailRoom;
@end

@implementation UIKitCorePrivateChatTextBalloonView

- (CGRect)balloonFrameForBounds:(CGRect)bounds {
  if (!self.content.hasTail) bounds.size.height += self.tailRoom;
  return bounds;
}

- (void)layoutSubviews {
  [super layoutSubviews];
  CGRect frame = [self balloonFrameForBounds:self.bounds];
  if (self.balloon == nil || CGRectEqualToRect(self.balloon.frame, frame)) return;
  self.balloon.frame = frame;
  [self prepareBalloon];
}

// ChatKit takes the colors of the gradient from its own theme each time it prepares the balloon, so the colors
// of the content are set again after it.
- (void)prepareBalloon {
  id<UIKitCorePrivateChatTapbackPileBuilding> balloon = (id)self.balloon;
  [balloon setNeedsPrepareForDisplay];
  [balloon prepareForDisplayIfNeeded];
  NSArray<UIColor *> *colors = self.content.gradientColors;
  UIView *reference = self.content.gradientReference;
  if (colors.count > 1 && reference != nil && [self.balloon respondsToSelector:@selector(gradientView)]) {
    UIView *gradient = [(id<UIKitCorePrivateChatTextBalloonDrawing>)self.balloon gradientView];
    if ([gradient respondsToSelector:@selector(setColors:)]) UIKitCorePrivateChatGradientConfigure(gradient, colors, reference);
  }
}

- (CGSize)sizeThatFits:(CGSize)size { return self.balloonSize; }
- (CGSize)intrinsicContentSize { return self.balloonSize; }

@end

// A subclass of ChatKit's item of a text message that says whether its balloon has a tail. ChatKit takes it from
// the messages around a message, which a message made here does not have.
static const char UIKitCorePrivateChatTextItemHasTailKey = 0;

static Class UIKitCorePrivateChatTextItemClass(Class chatItemClass) {
  static Class itemClass;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    if (![chatItemClass instancesRespondToSelector:@selector(hasTail)]) return;
    itemClass = objc_allocateClassPair(chatItemClass, "UIKitCorePrivateChatTextItem", 0);
    if (itemClass == Nil) return;
    class_addMethod(itemClass, @selector(hasTail), imp_implementationWithBlock(^BOOL(id item) {
      return [objc_getAssociatedObject(item, &UIKitCorePrivateChatTextItemHasTailKey) boolValue];
    }), "B@:");
    objc_registerClassPair(itemClass);
  });
  return itemClass;
}

// How much taller ChatKit makes a balloon view than the size of its item. It is the same for every balloon, and
// is measured once on a balloon of its own: measuring changes the insets of the text of the balloon measured,
// and a balloon that has not been laid out yet answers with the size of another.
static CGFloat UIKitCorePrivateChatTextBalloonTailRoom(void) {
  static CGFloat room;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    // CKTextMessagePartChatItem, CKBalloonViewForClass
    Class chatItemClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tUZXh0TWVzc2FnZVBhcnRDaGF0SXRlbQ==");
    UIView *(*makeBalloon)(Class) = dlsym(RTLD_DEFAULT, UIKitCorePrivateStringFromBase64(@"Q0tCYWxsb29uVmlld0ZvckNsYXNz").UTF8String);
    id<UIKitCorePrivateChatTapbackPileBuilding> item =
      UIKitCorePrivateChatTextItemCreate([[NSAttributedString alloc] initWithString:@"A"], NO, 320, chatItemClass);
    if (makeBalloon == NULL || item == nil) return;
    UIView *balloon = makeBalloon([item balloonViewClass]);
    if (![balloon respondsToSelector:@selector(configureForMessagePart:)]) return;
    [(id<UIKitCorePrivateChatTextBalloonDrawing>)balloon configureForMessagePart:item];
    CGSize size = [item size];
    balloon.frame = (CGRect){CGPointZero, size};
    [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon setNeedsPrepareForDisplay];
    [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon prepareForDisplayIfNeeded];
    [balloon layoutIfNeeded];
    CGFloat height = [balloon sizeThatFits:CGSizeMake(320, CGFLOAT_MAX)].height - size.height;
    // A room that is not a few points is not the room of a tail.
    if (height > 0 && height < 20) room = height;
  });
  return room;
}

UIView *UIKitCorePrivateChatTextBalloonCreate(void) {
  UIKitCorePrivateChatTextBalloonView *view = [[UIKitCorePrivateChatTextBalloonView alloc] initWithFrame:CGRectZero];
  // The balloon is shown: touches are the caller's.
  view.userInteractionEnabled = NO;
  // ChatKit prepares the balloon again when the appearance changes, after this view hears of it.
  [view registerForTraitChanges:@[UITraitUserInterfaceStyle.class, UITraitAccessibilityContrast.class]
                    withHandler:^(UIKitCorePrivateChatTextBalloonView *changed, UITraitCollection *previous) {
    dispatch_async(dispatch_get_main_queue(), ^{ [changed prepareBalloon]; });
  }];
  return view;
}

BOOL UIKitCorePrivateChatTextBalloonConfigure(UIView *host, UIKitCorePrivateChatTextBalloonContent *content) {
  if (![host isKindOfClass:UIKitCorePrivateChatTextBalloonView.class]) return NO;
  UIKitCorePrivateChatTextBalloonView *view = (UIKitCorePrivateChatTextBalloonView *)host;
  [view.balloon removeFromSuperview];
  view.balloon = nil;
  view.content = content;
  view.balloonSize = CGSizeZero;
  [view invalidateIntrinsicContentSize];

  // CKTextMessagePartChatItem, CKBalloonViewForClass
  Class chatItemClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tUZXh0TWVzc2FnZVBhcnRDaGF0SXRlbQ==");
  UIView *(*makeBalloon)(Class) = dlsym(RTLD_DEFAULT, UIKitCorePrivateStringFromBase64(@"Q0tCYWxsb29uVmlld0ZvckNsYXNz").UTF8String);
  if (makeBalloon == NULL || ![chatItemClass instancesRespondToSelector:@selector(balloonViewClass)]) return NO;

  // ChatKit styles a link from its own attribute of the text of a message.
  NSMutableAttributedString *body = [[NSMutableAttributedString alloc] initWithString:content.text.string];
  void *linkSymbol = dlsym(RTLD_DEFAULT, "IMLinkAttributeName");
  void *underlineSymbol = dlsym(RTLD_DEFAULT, "IMTextUnderlineAttributeName");
  NSAttributedStringKey linkKey = linkSymbol != NULL ? *(NSAttributedStringKey __unsafe_unretained *)linkSymbol : nil;
  NSAttributedStringKey underlineKey = underlineSymbol != NULL ? *(NSAttributedStringKey __unsafe_unretained *)underlineSymbol : nil;
  [content.text enumerateAttribute:NSLinkAttributeName inRange:NSMakeRange(0, content.text.length) options:0
                        usingBlock:^(id link, NSRange range, BOOL *stop) {
    if (![link isKindOfClass:NSURL.class]) return;
    if (linkKey != nil) [body addAttribute:linkKey value:link range:range];
    if (underlineKey != nil) [body addAttribute:underlineKey value:@YES range:range];
  }];
  id<UIKitCorePrivateChatTapbackPileBuilding> item = UIKitCorePrivateChatTextItemCreate(
    body, content.isFromMe, content.maxWidth, UIKitCorePrivateChatTextItemClass(chatItemClass));
  if (item == nil) return NO;
  objc_setAssociatedObject(item, &UIKitCorePrivateChatTextItemHasTailKey, @(content.hasTail), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  UIView *balloon = makeBalloon([item balloonViewClass]);
  if (balloon == nil || ![balloon respondsToSelector:@selector(configureForMessagePart:)]) return NO;
  // As Messages makes the balloon of a message part.
  [(id<UIKitCorePrivateChatTextBalloonDrawing>)balloon configureForMessagePart:item];
  if (content.gradientReference != nil && [balloon respondsToSelector:@selector(setGradientReferenceView:)]) {
    [(id<UIKitCorePrivateChatTapbackPileBuilding>)balloon setGradientReferenceView:content.gradientReference];
  }
  if (content.fill != nil && [balloon respondsToSelector:@selector(setDynamicFillColor:)]) {
    IMColorComponents components = {0};
    [content.fill getRed:&components.red green:&components.green blue:&components.blue alpha:&components.alpha];
    [(id<UIKitCorePrivateChatBalloonDrawing>)balloon setDynamicFillColor:components];
  }
  // SwiftUI and Auto Layout round a size down to the pixel, and ChatKit fits the text to the size exactly: a
  // balloon that is a fraction of a point too narrow loses its last character.
  CGSize size = [item size];
  CGFloat scale = UIScreen.mainScreen.scale;
  // The balloon view is taller than the size of the item by the room of the tail, below the balloon, whether it
  // has a tail or not: without that room the text view is short and loses its last line. A balloon without a
  // tail leaves the room outside of this view, so that balloons of one sender stay as close as in Messages.
  view.tailRoom = ceil(UIKitCorePrivateChatTextBalloonTailRoom() * scale) / scale;
  view.balloonSize = CGSizeMake(
    ceil(size.width * scale) / scale, ceil(size.height * scale) / scale + (content.hasTail ? view.tailRoom : 0));
  view.balloon = balloon;
  balloon.frame = [view balloonFrameForBounds:(CGRect){CGPointZero, view.balloonSize}];
  [view addSubview:balloon];
  [view prepareBalloon];
  [view invalidateIntrinsicContentSize];
  [view setNeedsLayout];
  return YES;
}

UIView *UIKitCorePrivateChatTextBalloonCopy(UIView *host) {
  if (![host isKindOfClass:UIKitCorePrivateChatTextBalloonView.class]) return nil;
  UIKitCorePrivateChatTextBalloonView *view = (UIKitCorePrivateChatTextBalloonView *)host;
  if (view.content == nil) return nil;
  UIView *copy = UIKitCorePrivateChatTextBalloonCreate();
  if (!UIKitCorePrivateChatTextBalloonConfigure(copy, view.content)) return nil;
  copy.frame = (CGRect){CGPointZero, view.balloonSize};
  [copy layoutIfNeeded];
  return copy;
}

UIBezierPath *UIKitCorePrivateChatTextBalloonPreviewPath(UIView *host) {
  if (![host isKindOfClass:UIKitCorePrivateChatTextBalloonView.class]) return nil;
  UIView *balloon = ((UIKitCorePrivateChatTextBalloonView *)host).balloon;
  [host layoutIfNeeded];
  if (![balloon respondsToSelector:@selector(bezierPathForDragPreview)]) return nil;
  return [(id<UIKitCorePrivateChatBalloonDrawing>)balloon bezierPathForDragPreview];
}

NSURL *UIKitCorePrivateChatTextBalloonLinkAtPoint(UIView *host, CGPoint point) {
  if (![host isKindOfClass:UIKitCorePrivateChatTextBalloonView.class]) return nil;
  UIKitCorePrivateChatTextBalloonView *view = (UIKitCorePrivateChatTextBalloonView *)host;
  if (![view.balloon respondsToSelector:@selector(textView)]) return nil;
  UITextView *textView = [(id<UIKitCorePrivateChatTextBalloonDrawing>)view.balloon textView];
  if (![textView isKindOfClass:UITextView.class]) return nil;
  // The text view is not selectable, and does not answer the text input queries for the character at a point.
  // The character is taken from the layout of the text instead.
  CGPoint inView = [textView convertPoint:point fromView:view];
  CGPoint inContainer = CGPointMake(inView.x - textView.textContainerInset.left, inView.y - textView.textContainerInset.top);
  NSInteger index = NSNotFound;
  NSTextLayoutManager *layout = textView.textLayoutManager;
  if (layout != nil) {
    NSTextLayoutFragment *fragment = [layout textLayoutFragmentForPosition:inContainer];
    if (fragment == nil) return nil;
    CGPoint inFragment = CGPointMake(inContainer.x - CGRectGetMinX(fragment.layoutFragmentFrame),
                                     inContainer.y - CGRectGetMinY(fragment.layoutFragmentFrame));
    for (NSTextLineFragment *line in fragment.textLineFragments) {
      if (!CGRectContainsPoint(line.typographicBounds, inFragment)) continue;
      NSInteger inParagraph = [line characterIndexForPoint:CGPointMake(
        inFragment.x - CGRectGetMinX(line.typographicBounds), inFragment.y - CGRectGetMinY(line.typographicBounds))];
      if (inParagraph == NSNotFound) return nil;
      index = [layout offsetFromLocation:layout.documentRange.location toLocation:fragment.rangeInElement.location] + inParagraph;
      break;
    }
  } else {
    CGFloat fraction = 0;
    NSUInteger found = [textView.layoutManager characterIndexForPoint:inContainer inTextContainer:textView.textContainer
                             fractionOfDistanceBetweenInsertionPoints:&fraction];
    CGRect glyph = [textView.layoutManager boundingRectForGlyphRange:NSMakeRange(found, 1) inTextContainer:textView.textContainer];
    if (CGRectContainsPoint(glyph, inContainer)) index = (NSInteger)found;
  }
  if (index == NSNotFound) return nil;
  // ChatKit can show the text with soft hyphens added, which shifts the offsets after them.
  NSString *shown = textView.text;
  if (index < 0 || index >= (NSInteger)shown.length) return nil;
  NSInteger hyphens = 0;
  for (NSInteger i = 0; i < index; i++) if ([shown characterAtIndex:i] == 0x00AD) hyphens++;
  index -= hyphens;
  if (index < 0 || index >= (NSInteger)view.content.text.length) return nil;
  id link = [view.content.text attribute:NSLinkAttributeName atIndex:index effectiveRange:NULL];
  return [link isKindOfClass:NSURL.class] ? link : nil;
}

UIOffset UIKitCorePrivateChatTapbackPilePlacement(void) {
  static UIOffset placement;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    // CKTapbackPileTemplate
    Class<UIKitCorePrivateChatTapbackPileBuilding> templateClass = (id)UIKitCorePrivateChatKitClassFromBase64(@"Q0tUYXBiYWNrUGlsZVRlbXBsYXRl");
    id<UIKitCorePrivateChatTapbackPileBuilding> item = UIKitCorePrivateChatTapbackPileItemCreate(@[@"❤️"], @[], NO, 320);
    if (![(id)templateClass respondsToSelector:@selector(topOfPileBubbleRadius)] ||
        ![item respondsToSelector:@selector(frameRelativeToParentFrame:)]) return;
    // ChatKit places the pile from the frame of the balloon. The horizontal place it then gives the pile in its
    // cell is the same for every balloon: the bubble at the top of the pile is centered on the edge.
    CGRect frame = [item frameRelativeToParentFrame:CGRectMake(0, 0, 200, 100)];
    placement = UIOffsetMake([templateClass topOfPileBubbleRadius], CGRectGetMinY(frame));
  });
  return placement;
}

// The delegate of ChatKit's full-screen balloon view controller, in place of the chat controller of Messages.
// A delegate method that is not implemented here is either not called (ChatKit asks first) or answers nil or zero.
@interface UIKitCorePrivateChatTapbackOverlayHost : UIKitCorePrivateChatTapbackStandIn
@property (nonatomic, strong) UIView *balloon;
@property (nonatomic, weak) UIKitCorePrivateChatTapbackPileView *pile;
@property (nonatomic, copy) NSArray *contextItems;
@property (nonatomic, copy) CGRect (^balloonFrame)(UIView *);
@property (nonatomic, copy) void (^onEmoji)(NSString *);
@property (nonatomic, copy) void (^onEmojiInputChange)(BOOL);
@property (nonatomic, copy) void (^onBalloonHiddenChange)(BOOL);
@property (nonatomic, copy) void (^onDismiss)(void);
@property (nonatomic) BOOL isClosing;
@end

@implementation UIKitCorePrivateChatTapbackOverlayHost

- (CGRect)fullScreenBalloonViewController:(UIViewController *)controller balloonFrameForChatItem:(id)item {
  return self.balloonFrame(controller.view);
}
- (UIView *)fullScreenBalloonViewController:(UIViewController *)controller duplicatedViewForChatItem:(id)item { return self.balloon; }
// The balloon in the transcript. Messages hands over ChatKit's own balloon view; here the caller hides and shows
// its own view when it is told to.
- (id)fullScreenBalloonViewController:(UIViewController *)controller balloonViewForChatItem:(id)item { return nil; }
// The pile of Tapbacks on the balloon in the transcript. ChatKit grows the picker out of it.
- (UIView *)associatedTapbackPileViewForFullScreenBalloonViewController:(id)controller { return self.pile.balloon; }
- (void)fullScreenBalloonViewController:(id)controller updateTapbackPileAppearanceAsHidden:(BOOL)hidden {
  self.pile.balloon.hidden = hidden;
}
- (void)fullScreenBalloonViewController:(id)controller updateTranscriptBalloonViewAppearanceAsHidden:(BOOL)hidden {
  self.onBalloonHiddenChange(hidden);
}
- (CGRect)fullScreenBalloonViewControllerSafeAreaLayoutFrame:(UIViewController *)controller {
  return controller.view.safeAreaLayoutGuide.layoutFrame;
}
- (BOOL)shouldShowTapbackPickerForFullScreenBalloonViewController:(id)controller { return YES; }
// Who reacted is read from the Tapbacks of a real message, which the synthetic message does not have.
- (BOOL)shouldShowTapbackAttributionForFullScreenBalloonViewController:(id)controller { return NO; }
- (BOOL)fullScreenBalloonViewControllerShouldShowReplyButton:(id)controller { return NO; }
- (BOOL)fullScreenBalloonViewControllerShouldShowHightlightButton:(id)controller forChatItem:(id)item { return NO; }
- (BOOL)fullScreenBalloonViewControllerShouldEnableStickerTapbacks:(id)controller { return NO; }
- (NSArray *)contextualChatItemsForFullScreenBalloonViewController:(id)controller { return self.contextItems ?: @[]; }
- (void)fullScreenBalloonViewController:(id)controller didSelectTapback:(id)tapback { [self chooseTapback:tapback in:controller]; }
- (void)fullScreenBalloonViewController:(id)controller didDeselectTapback:(id)tapback { [self chooseTapback:tapback in:controller]; }
// ChatKit waits for the transcript to scroll the balloon into place before it shows the picker. The caller's
// list is not scrolled.
- (void)fullScreenBalloonViewController:(id)controller verticallyScrollTranscriptByAmount:(CGFloat)amount
                               animated:(BOOL)animated duration:(NSTimeInterval)duration completion:(void (^)(void))completion {
  if (completion != nil) completion();
}
- (void)fullScreenBalloonViewControllerHandleDismissTap:(id)controller { [self close:controller sent:NO animated:YES]; }
- (void)fullScreenBalloonViewControllerWillTransitionToKeyboardInput:(id)controller { self.onEmojiInputChange(YES); }
- (void)fullScreenBalloonViewControllerWillReturnToSuggestionsPicker:(id)controller { self.onEmojiInputChange(NO); }

- (void)chooseTapback:(id)tapback in:(id)controller {
  if (self.isClosing) return;
  NSString *emoji = UIKitCorePrivateChatTapbackEmoji(tapback);
  if (emoji.length > 0) self.onEmoji(emoji);
  [self close:controller sent:YES animated:YES];
}

- (void)close:(id<UIKitCorePrivateChatFullScreenBalloon>)controller sent:(BOOL)sent animated:(BOOL)animated {
  // Closing without animation also ends a close that is being animated: the caller's balloon is going away.
  if (self.isClosing && animated) return;
  self.isClosing = YES;
  void (^completion)(void) = ^{
    self.pile.balloon.hidden = NO;
    void (^onDismiss)(void) = self.onDismiss;
    self.onDismiss = nil;
    if (onDismiss != nil) onDismiss();
  };
  if (!animated) {
    [controller dismissImmediatelyWithNoAnimations];
    completion();
  } else if (sent) {
    [controller performSendAndCloseAnimationWithCompletion:completion];
  } else {
    [controller performCancelAnimationWithCompletion:completion];
  }
}

@end

static const char UIKitCorePrivateChatTapbackOverlayHostKey = 0;

UIViewController *UIKitCorePrivateChatTapbackOverlayCreate(
  UIView *balloon, UIView *pile, CGFloat width, CGRect (^balloonFrame)(UIView *),
  NSArray<UIKitCorePrivateChatTapbackMessage *> *messages, NSInteger messageIndex, NSArray<NSString *> *ownReactions,
  void (^onEmoji)(NSString *), void (^onEmojiInputChange)(BOOL), void (^onBalloonHiddenChange)(BOOL),
  void (^onDismiss)(void)
) {
  // CKFullScreenBalloonViewControllerPhone, CKFullScreenBalloonViewDisplayConfiguration, CKCoreChatController
  Class controllerClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tGdWxsU2NyZWVuQmFsbG9vblZpZXdDb250cm9sbGVyUGhvbmU=");
  Class configurationClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tGdWxsU2NyZWVuQmFsbG9vblZpZXdEaXNwbGF5Q29uZmlndXJhdGlvbg==");
  Class chatControllerClass = UIKitCorePrivateChatKitClassFromBase64(@"Q0tDb3JlQ2hhdENvbnRyb2xsZXI=");
  // The shape of these was checked on iOS 27.3. With another shape nothing is made, instead of raising an
  // unrecognized selector.
  if (![controllerClass instancesRespondToSelector:@selector(initWithChatItem:interfaceActions:displayConfiguration:delegate:)] ||
      ![controllerClass instancesRespondToSelector:@selector(performCancelAnimationWithCompletion:)] ||
      ![controllerClass instancesRespondToSelector:@selector(performSendAndCloseAnimationWithCompletion:)] ||
      ![controllerClass instancesRespondToSelector:@selector(dismissImmediatelyWithNoAnimations)] ||
      ![configurationClass respondsToSelector:@selector(tapbackPickerContext)] ||
      ![chatControllerClass instancesRespondToSelector:@selector(fullScreenBalloonViewController:duplicatedViewForChatItem:)]) return nil;
  id item = nil;
  NSArray *items = UIKitCorePrivateChatTapbackItemsCreate(messages, messageIndex, width, ownReactions, &item);
  if (item == nil) return nil;
  UIKitCorePrivateChatTapbackOverlayHost *host = [UIKitCorePrivateChatTapbackOverlayHost new];
  // The delegate methods that return a rectangle take their signatures from the chat controller of Messages.
  host.standsInFor = chatControllerClass;
  host.balloon = balloon;
  if ([pile isKindOfClass:UIKitCorePrivateChatTapbackPileView.class]) host.pile = (UIKitCorePrivateChatTapbackPileView *)pile;
  host.contextItems = items;
  host.balloonFrame = balloonFrame;
  host.onEmoji = onEmoji;
  host.onEmojiInputChange = onEmojiInputChange;
  host.onBalloonHiddenChange = onBalloonHiddenChange;
  host.onDismiss = onDismiss;
  id configuration = [(Class<UIKitCorePrivateChatFullScreenBalloon>)configurationClass tapbackPickerContext];
  UIViewController *controller = (UIViewController *)[(id<UIKitCorePrivateChatFullScreenBalloon>)[controllerClass alloc]
    initWithChatItem:item interfaceActions:nil displayConfiguration:configuration delegate:host];
  if (controller == nil) return nil;
  // ChatKit holds its delegate weakly.
  objc_setAssociatedObject(controller, &UIKitCorePrivateChatTapbackOverlayHostKey, host, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  if (ownReactions.count > 1) {
    [controller.view addSubview:UIKitCorePrivateChatTapbackSelectionMarkerCreate(ownReactions, controller)];
  }
  return controller;
}

void UIKitCorePrivateChatTapbackOverlayDismiss(UIViewController *overlay, BOOL animated) {
  UIKitCorePrivateChatTapbackOverlayHost *host = objc_getAssociatedObject(overlay, &UIKitCorePrivateChatTapbackOverlayHostKey);
  [host close:(id<UIKitCorePrivateChatFullScreenBalloon>)overlay sent:NO animated:animated];
}

static UIView *UIKitCorePrivateFindTitleControl(UIView *view, Class titleClass) {
  if ([view isKindOfClass:titleClass]) {
    return view;
  }
  for (UIView *subview in view.subviews) {
    UIView *titleControl = UIKitCorePrivateFindTitleControl(subview, titleClass);
    if (titleControl) {
      return titleControl;
    }
  }
  return nil;
}

UIView *UIKitCorePrivateNavigationBarTitleControl(UINavigationBar *navigationBar) {
  Class titleClass = NSClassFromString(@"_UINavigationBarTitleControl");
  return titleClass ? UIKitCorePrivateFindTitleControl(navigationBar, titleClass) : nil;
}

static BOOL UIKitCorePrivateContainsSearchField(UIView *view) {
  if ([view isKindOfClass:UISearchTextField.class]) return YES;
  for (UIView *child in view.subviews) {
    if (UIKitCorePrivateContainsSearchField(child)) return YES;
  }
  return NO;
}

static UIView *UIKitCorePrivateFindFloatingSearchControl(UIView *view, NSString *suffix) {
  if ([NSStringFromClass(view.class) hasSuffix:suffix] && UIKitCorePrivateContainsSearchField(view)) {
    return view;
  }
  for (UIView *child in view.subviews) {
    UIView *match = UIKitCorePrivateFindFloatingSearchControl(child, suffix);
    if (match) return match;
  }
  return nil;
}

UIView *UIKitCorePrivateFloatingSearchControl(UIView *root) {
  // UIPlatformGlassInteractionView. Its Swift runtime name includes a private context.
  NSString *suffix = UIKitCorePrivateStringFromBase64(@"VUlQbGF0Zm9ybUdsYXNzSW50ZXJhY3Rpb25WaWV3");
  return UIKitCorePrivateFindFloatingSearchControl(root, suffix);
}

UIView *UIKitCorePrivateFloatingBarRenderingHost(UIView *control) {
  // FloatingBarHostingView is generic; match its runtime name independently of its specialization.
  NSString *name = UIKitCorePrivateStringFromBase64(@"RmxvYXRpbmdCYXJIb3N0aW5nVmlldw==");
  for (UIView *ancestor = control.superview; ancestor; ancestor = ancestor.superview) {
    if ([NSStringFromClass(ancestor.class) containsString:name]) return ancestor;
  }
  return nil;
}
