//
//  CEStandardPaths.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/22/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CEStandardPaths.h"

@implementation CEStandardPaths

+ (NSURL*) documents
{
  return [self standardURL:NSDocumentDirectory];
}

+ (NSURL*) standardURL:(NSSearchPathDirectory) directory
{
  NSArray* possibleURLs = [[NSFileManager defaultManager] URLsForDirectory:directory
                                                                 inDomains:NSUserDomainMask];
  NSURL* result;
  
  if ([possibleURLs count] >= 1) {
    // Use the first directory (if multiple are returned)
    result = [possibleURLs objectAtIndex:0];
  }
  
  return result;
}

@end
