//
//  main.m
//  ObjectiveCErrorHandlingExample
//
//  Created by Adil Hussain on 21/02/2026.
//

#import <Foundation/Foundation.h>

static NSString * const APIErrorDomain = @"API";

typedef NS_ENUM(NSInteger, APIErrorCode) {
    APIErrorCodeClientUpgradeRequired = 1001,
};

static NSString * SomeFunction(int clientAppVersion, NSError **error) {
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

static BOOL IsClientUpgradeRequiredError(NSError * _Nonnull error) {
    return [error.domain isEqualToString:APIErrorDomain] && error.code == APIErrorCodeClientUpgradeRequired;
}

int main(int argc, const char * argv[]) {
    NSError *error = nil;
    
    NSString *result = SomeFunction(1, &error);
    
    if (error) {
        if (IsClientUpgradeRequiredError(error)) {
            NSLog(@"Error: Client upgrade required.");
        } else {
            NSLog(@"Error: Something went wrong.");
        }
        return EXIT_FAILURE;
    }
    
    NSLog(@"Success: %@", result);
    return EXIT_SUCCESS;
}
