#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

extern NSString * const APIErrorDomain;

typedef NS_ENUM(NSInteger, APIErrorCode) {
    APIErrorCodeClientUpgradeRequired = 1001,
};

@interface Demo : NSObject

+ (NSString * _Nullable)someFunctionWithClientAppVersion:(NSInteger)clientAppVersion
                                                   error:(NSError * _Nullable * _Nullable)error;

@end

@interface NSError (Demo)

- (BOOL)isClientUpgradeRequiredError;

@end

NS_ASSUME_NONNULL_END

