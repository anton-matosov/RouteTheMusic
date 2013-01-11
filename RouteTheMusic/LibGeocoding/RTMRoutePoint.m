//
//  RTMRoutePoint.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRoutePoint.h"

@implementation RTMRoutePoint

+(RTMRoutePoint*) withCoordinate:(CLLocationCoordinate2D) coordinate
{
  RTMRoutePoint* point = [RTMRoutePoint new];
  point.coordinate = coordinate;
  
  return point;
}

@end
