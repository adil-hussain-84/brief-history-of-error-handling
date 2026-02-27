#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

extern NSString * const APIErrorDomain;

typedef NS_ENUM(NSInteger, APIErrorCode) {
    APIErrorCodeClientUpgradeRequired = 1001,
};

NSString * _Nullable SomeFunction(int clientAppVersion, NSError ** _Nullable error);

BOOL IsClientUpgradeRequiredError(NSError * _Nonnull error);

NS_ASSUME_NONNULL_END
