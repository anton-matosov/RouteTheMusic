//
//  RTMRoutePoint.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRoutePoint.h"

@implementation RTMRoutePoint

static NSString* coordinateLatitudeKey = @"latitude";
static NSString* coordinateLongitudeKey = @"longitude";
static NSString* versionKey = @"version";
static NSString* locationKey = @"location";

enum Versions
{
  coordinatesOnly = 0,
  fullClLocationInsteadCoordinates,
  
  currentVersion
};

+(RTMRoutePoint*) withLocation:(CLLocation*) location;
{
  RTMRoutePoint* point = [RTMRoutePoint new];
  point.location = location;
  
  return point;
}

#pragma mark - NSCoding Protocol

- (void)encodeWithCoder:(NSCoder *)encoder;
{
  [encoder encodeObject:self.location forKey:locationKey];
}

- (id)initWithCoder:(NSCoder *)decoder
{
  if ( !(self = [super init]) )
  {
    return nil;
  }
  
  CLLocationCoordinate2D coordinate = CLLocationCoordinate2DMake([decoder decodeDoubleForKey:coordinateLatitudeKey], [decoder decodeDoubleForKey:coordinateLongitudeKey]);
  
  if (CLLocationCoordinate2DIsValid(coordinate)) {
    self.location = [[CLLocation alloc] initWithLatitude:coordinate.latitude longitude:coordinate.longitude];
  }
  else
  {
    self.location = [decoder decodeObjectForKey:locationKey];
  }
  
  return self;
}

@end
