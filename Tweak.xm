#import <UIKit/UIKit.h>

@interface SBControlCenterController : NSObject
+ (instancetype)sharedInstance;
- (void)presentAnimated:(BOOL)animated completion:(id)completion;
@end

@interface SBControlCenterContainerView : UIView
@end

// Передвигаем саму панель Control Center наверх
%hook SBControlCenterContainerView

- (void)layoutSubviews {
    %orig;

    CGRect frame = self.frame;
    CGFloat topMargin = 20.0; // отступ под строку состояния

    // Сдвигаем панель к верхнему краю экрана
    frame.origin.y = topMargin;

    // Если нужно сдвинуть ещё и вправо (когда панель уже ширины экрана)
    if (self.superview) {
        CGFloat screenWidth = self.superview.bounds.size.width;
        if (frame.size.width < screenWidth) {
            frame.origin.x = screenWidth - frame.size.width - 12.0;
        }
    }

    self.frame = frame;
}

%end

// Жест свайпа вниз в правом верхнем углу для открытия панели
%hook SpringBoard

- (void)applicationDidFinishLaunching:(id)application {
    %orig;

    UIWindow *mainWindow = [[UIApplication sharedApplication] keyWindow];
    if (!mainWindow) return;

    UISwipeGestureRecognizer *swipeDown = [[UISwipeGestureRecognizer alloc]
        initWithTarget:self
                action:@selector(trcc_handleTopRightSwipe:)];
    swipeDown.direction = UISwipeGestureRecognizerDirectionDown;
    swipeDown.cancelsTouchesInView = NO;
    [mainWindow addGestureRecognizer:swipeDown];
}

%new
- (void)trcc_handleTopRightSwipe:(UISwipeGestureRecognizer *)gesture {
    UIView *view = gesture.view;
    CGPoint location = [gesture locationInView:view];
    CGFloat width = view.bounds.size.width;

    if (location.x > (width * 0.66) && location.y < 60.0) {
        [[%c(SBControlCenterController) sharedInstance] presentAnimated:YES completion:nil];
    }
}

%end