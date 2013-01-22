//
//  CoreExtensions.m
//  CoreExtensions
//
//  Created by Anton Matosov on 1/9/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CoreExtensions.h"

@implementation CoreExtensions

+ (NSString*) date:(NSDate*)date withFormat:(NSString*)format
{
  NSDateFormatter *dateFormatter = [NSDateFormatter new];
  [dateFormatter setDateFormat:format];
  
  return [dateFormatter stringFromDate:date];
}

@end
