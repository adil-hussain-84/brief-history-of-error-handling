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
        if ([Demo isClientUpgradeRequiredError:error]) {
            NSLog(@"Error: Client upgrade required.");
        } else {
            NSLog(@"Error: Something went wrong.");
        }
        return EXIT_FAILURE;
    }
    
    NSLog(@"Success: %@", result);
    return EXIT_SUCCESS;
}
