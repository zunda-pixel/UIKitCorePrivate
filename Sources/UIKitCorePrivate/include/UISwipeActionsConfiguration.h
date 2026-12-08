#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, TBPSwipeActionsStyle) {
    TBPSwipeActionsStyleStandard = 0,
    TBPSwipeActionsStyleCircular = 1,
    TBPSwipeActionsStyleRounded = 2,
};

@interface UISwipeActionsConfiguration (UIKitCorePrivate)

@property (nonatomic, setter=_setSwipeActionsStyle:) TBPSwipeActionsStyle _swipeActionsStyle;
@property (nonatomic, setter=_setRoundedStyleCornerRadius:) CGFloat _roundedStyleCornerRadius;
@property (nonatomic, setter=_setAutosizesButtons:) BOOL _autosizesButtons;

@end

NS_ASSUME_NONNULL_END
