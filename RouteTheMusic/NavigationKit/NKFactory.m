//
//  NKFactory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKFactory.h"
#import "NKMapKitFactory.h"

static id<NKFactoryProtocol> _instance = nil;
NSString* factoryInstanceKeyName = @"NKFactoryInstanceType";

@implementation NKFactory

+ (id<NKFactoryProtocol>) instance
{
  if ( ! _instance) {
    id instanceClass;// = [[NSUserDefaults standardUserDefaults] valueForKey:factoryInstanceKeyName];
    if (instanceClass) {
      _instance = [instanceClass new];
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
    //[[NSUserDefaults standardUserDefaults] setValue:instance.class forKey:factoryInstanceKeyName];
    _instance = instance;
  }
}

@end
