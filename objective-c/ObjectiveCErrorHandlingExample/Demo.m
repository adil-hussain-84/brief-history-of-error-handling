#import "Demo.h"

NSString * const APIErrorDomain = @"API";

NSString * _Nullable SomeFunction(int clientAppVersion, NSError ** _Nullable error) {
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

BOOL IsClientUpgradeRequiredError(NSError * _Nonnull error) {
    return [error.domain isEqualToString:APIErrorDomain] && error.code == APIErrorCodeClientUpgradeRequired;
    
}
