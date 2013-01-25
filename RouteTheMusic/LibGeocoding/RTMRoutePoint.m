//
//  RTMRoutePoint.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRoutePoint.h"

@implementation RTMRoutePoint

NSString* coordinateLatitudeKey = @"latitude";
NSString* coordinateLongitudeKey = @"longitude";

+(RTMRoutePoint*) withCoordinate:(CLLocationCoordinate2D) coordinate
{
  RTMRoutePoint* point = [RTMRoutePoint new];
  point.coordinate = coordinate;
  
  return point;
}

#pragma mark - NSCoding Protocol

- (void)encodeWithCoder:(NSCoder *)encoder;
{
  [encoder encodeDouble:self.coordinate.latitude forKey:coordinateLatitudeKey];
  [encoder encodeDouble:self.coordinate.longitude forKey:coordinateLongitudeKey];
}

- (id)initWithCoder:(NSCoder *)decoder
{
  if ( !(self = [super init]) )
  {
    return nil;
  }
  
  self.coordinate = CLLocationCoordinate2DMake([decoder decodeDoubleForKey:coordinateLatitudeKey], [decoder decodeDoubleForKey:coordinateLongitudeKey]);
  
  return self;
}

@end
