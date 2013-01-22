//
//  RTMRoute.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRoute.h"
#import "CoreExtensions.h"
#import "RTMRoutePoint.h"

@interface RTMRoute()
@property (strong, nonatomic) NSMutableArray* routePoints;
@property (nonatomic) BOOL isVisible;
@end


@implementation RTMRoute

-(NSMutableArray*) routePoints
{
  if (!_routePoints) {
    _routePoints = [NSMutableArray new];
  }
  return _routePoints;
}

-(NSArray*) points
{
  return self.routePoints;
}

-(void) addPoint:(CLLocationCoordinate2D) coordinate
{
  RTMRoutePoint* point = [RTMRoutePoint withCoordinate:coordinate];
  [self.routePoints addObject:point];
  point.marker = [self.delegate showRouteMarkerAtLocation:point.coordinate];
}


-(void) clear
{
  if ([self.routePoints count])
  {
    [self saveToFile];
  }
  [self hideFromMap];
  [self.routePoints removeAllObjects];
}

-(void) showOnMap
{
  if (![self.delegate respondsToSelector:@selector(showRouteMarkerAtLocation:)]) {
    return;
  }
  for (RTMRoutePoint* point in self.points) {
    point.marker = [self.delegate showRouteMarkerAtLocation:point.coordinate];
  }
  
  self.isVisible = YES;
}

-(void) hideFromMap
{
  if (![self.delegate respondsToSelector:@selector(hideRouteMarkerAtLocation:)]) {
    return;
  }
  
  //TODO: Optimize to use the RMMarkerManager (void)removeMarkers:(NSArray *)markers method
  for (RTMRoutePoint* point in self.points) {
    [self.delegate hideRouteMarkerAtLocation:point.marker];
    point.marker = nil;
  }
  
  self.isVisible = NO;
}

#pragma mark - Serialization

- (void)saveToFile
{
  NSString* date = [CoreExtensions date:[NSDate date] withFormat:@"dd_MM_yyyy hh_mm_ss"];
  NSString* currentRoute = [NSString stringWithFormat:@"route [%@].xml", date];
  
  NSURL* routeFileUrl = [[CEStandardPaths documents] URLByAppendingPathComponent:currentRoute];

  BOOL result = [NSKeyedArchiver archiveRootObject:self.routePoints toFile:routeFileUrl.path];
  if (result)
  {
    NSLog(@"Route saved as: \"%@\"", currentRoute);
  }
  else
  {
    NSLog(@"Route saving failed.");
  }
}


@end
