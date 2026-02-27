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
