//
//  NKFactory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKFactory.h"
#import "NKMapKitFactory.h"
#import "NKGoogleMapsFactory.h"

static id<NKFactoryProtocol> _instance = nil;
NSString* factoryInstanceKeyName = @"NKFactoryInstanceType";

@implementation NKFactory

+ (id<NKFactoryProtocol>) instance
{
  if ( ! _instance) {
    NSArray* instanceClasses = [[NSArray alloc] initWithObjects:
      NKMapKitFactory.class,
      NKGoogleMapsFactory.class,
      nil];
    
    NSNumber* instanceClassId = [[NSUserDefaults standardUserDefaults] valueForKey:factoryInstanceKeyName];
    NSInteger classId = [instanceClassId integerValue];
    if (classId < NKFactoryTypeMax)
    {
      _instance = [[instanceClasses objectAtIndex:classId] new];
    }
    else
    {
      [self configureWithInstance:[NKMapKitFactory new]];
    }
  }
  return _instance;
}

+ (void) configureWithInstance:(id<NKFactoryProtocol>) instance;
{
  if (_instance != instance)
  {
    [[NSUserDefaults standardUserDefaults] setValue:[NSNumber numberWithInt:[instance type]] forKey:factoryInstanceKeyName];
    _instance = instance;
  }
}

@end
