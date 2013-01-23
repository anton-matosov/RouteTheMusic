//
//  RTMRouteTracer.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRouteTracer.h"

@implementation RTMRouteTracer

-(RTMRoute*) route
{
  if (!_route) {
    _route = [RTMRoute new];
  }
  return _route;
}

-(void) locationChanged:(RTMCurrentLocation*)currentLocation fromLocation:(CLLocation *)oldLocation
{
  if (self.enabled)
  {
    [self.route addPoint:currentLocation.location.coordinate];
  }
}

- (void)clear
{
  [self.route clear];
}

@end
