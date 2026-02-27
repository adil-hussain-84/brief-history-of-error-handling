#import "Demo.h"

NSString * const APIErrorDomain = @"API";

@implementation Demo

+ (NSString * _Nullable)someFunctionWithClientAppVersion:(NSInteger)clientAppVersion
                                                   error:(NSError * _Nullable * _Nullable)error {
    if (clientAppVersion < 2) {
        if (error) {
            *error = [NSError errorWithDomain:APIErrorDomain
                                         code:APIErrorCodeClientUpgradeRequired
                                     userInfo:nil];
        }
        return nil;
    }
    return @"Some result";
}

+ (BOOL)isClientUpgradeRequiredError:(NSError * _Nonnull)error {
    return [error.domain isEqualToString:APIErrorDomain] && error.code == APIErrorCodeClientUpgradeRequired;
}

@end
