//
//  NKUserLocation.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKUserLocation.h"

@implementation NKUserLocation

@synthesize title;
@synthesize subtitle;

@synthesize updating;
@synthesize location = _location;
@synthesize coordinate;
@synthesize heading;

- (void) setLocation:(CLLocation*)newLocation
{
  if (_location != newLocation) {
    _location = newLocation;
    self.coordinate = _location.coordinate;
  }
}

@end
