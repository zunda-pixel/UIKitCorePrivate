#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, TBPSwipeActionsStyle) {
    TBPSwipeActionsStyleAutomatic = 0,
    TBPSwipeActionsStyleStandard = 1,
    TBPSwipeActionsStyleRounded = 2,
    TBPSwipeActionsStyleCircular = 3,
};

@interface UISwipeActionsConfiguration (UIKitCorePrivate)

@property (nonatomic, setter=_setSwipeActionsStyle:) TBPSwipeActionsStyle _swipeActionsStyle;
@property (nonatomic, setter=_setRoundedStyleCornerRadius:) CGFloat _roundedStyleCornerRadius;
@property (nonatomic, setter=_setAutosizesButtons:) BOOL _autosizesButtons;

@end

NS_ASSUME_NONNULL_END
