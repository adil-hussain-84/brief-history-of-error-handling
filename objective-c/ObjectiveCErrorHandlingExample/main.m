//
//  main.m
//  ObjectiveCErrorHandlingExample
//
//  Created by Adil Hussain on 21/02/2026.
//

#import <Foundation/Foundation.h>
#import "Demo.h"

int main(int argc, const char * argv[]) {
    NSError *error = nil;
    
    NSString *result = [Demo someFunctionWithClientAppVersion:1 error:&error];
    
    if (error) {
        if ([error isClientUpgradeRequiredError]) {
            NSLog(@"Error: This version of the app is no longer supported. Please upgrade to the latest version.");
        } else {
            NSLog(@"Error: Something went wrong. Please try again.");
        }
        return EXIT_SUCCESS;
    }
    
    NSLog(@"Success: %@", result);
    return EXIT_SUCCESS;
}
