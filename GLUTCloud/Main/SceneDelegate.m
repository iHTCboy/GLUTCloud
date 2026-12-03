//
//  SceneDelegate.m
//  GLUTCloud
//

#import "SceneDelegate.h"
#import "AppDelegate.h"
#import "HomeViewController.h"
#import "appMarco.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }

    UIWindowScene *windowScene = (UIWindowScene *)scene;
    UIWindow *window = [[UIWindow alloc] initWithWindowScene:windowScene];
    window.backgroundColor = [UIColor systemBackgroundColor];

    HomeViewController *homeV = [[HomeViewController alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:homeV];
    nav.navigationBar.barTintColor = appMainColor;
    window.rootViewController = nav;

    self.window = window;

    // Keep AppDelegate.window synchronized for legacy SDKs and code that inspect delegate.window
    AppDelegate *appDelegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    if ([appDelegate isKindOfClass:[AppDelegate class]]) {
        appDelegate.window = window;
    }

    [self.window makeKeyAndVisible];
}

@end
