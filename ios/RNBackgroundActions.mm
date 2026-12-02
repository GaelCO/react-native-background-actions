@import UIKit;
#import "RNBackgroundActions.h"

@implementation RNBackgroundActions {
    UIBackgroundTaskIdentifier bgTask;
}

RCT_EXPORT_MODULE()

- (void) _start
{
    [self _stop];
    bgTask = [[UIApplication sharedApplication] beginBackgroundTaskWithName:@"RNBackgroundActions" expirationHandler:^{
        [self onExpiration];
        [[UIApplication sharedApplication] endBackgroundTask: self->bgTask];
        self->bgTask = UIBackgroundTaskInvalid;
    }];
}

- (void) _stop
{
    if (bgTask != UIBackgroundTaskInvalid) {
        [[UIApplication sharedApplication] endBackgroundTask:bgTask];
        bgTask = UIBackgroundTaskInvalid;
    }
}

- (void)onExpiration
{
    [self emitOnExpiration];
}

- (void)start:(NSDictionary *)options
      resolve:(RCTPromiseResolveBlock)resolve
       reject:(RCTPromiseRejectBlock)reject
{
    [self _start];
    resolve(nil);
}

- (void)stop:(RCTPromiseResolveBlock)resolve
      reject:(RCTPromiseRejectBlock)reject
{
    [self _stop];
    resolve(nil);
}

// Android only: the JS never calls it on iOS, but the spec requires it on every platform.
- (void)updateNotification:(NSDictionary *)options
                   resolve:(RCTPromiseResolveBlock)resolve
                    reject:(RCTPromiseRejectBlock)reject
{
    resolve(nil);
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeRNBackgroundActionsSpecJSI>(params);
}

@end
