//
//  RTMRoute.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "RTMRoute.h"
#import "iCoreExtensions.h"
#import "RTMRoutePoint.h"

@interface RTMRoute()
@property (strong, nonatomic) NSMutableArray* routePoints;
@property (nonatomic) BOOL isVisible;
@property (nonatomic) BOOL isDirty;
@property (strong, nonatomic) NSString* filePath;

@end


@implementation RTMRoute

#pragma mark - Properties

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

-(NSString*) filePath
{
  if (!_filePath)
  {
    NSString* date = [iCoreExtensions date:[NSDate date] withFormat:@"dd_MM_yyyy hh_mm_ss"];
    NSString* currentRoute = [NSString stringWithFormat:@"route [%@].xml", date];
    
    NSURL* routeFileUrl = [[CEStandardPaths documents] URLByAppendingPathComponent:currentRoute];
    _filePath = routeFileUrl.path;
  }
  
  return _filePath;
}

#pragma mark - Methods

-(void) addPoint:(CLLocation*) location
{
  RTMRoutePoint* point = [RTMRoutePoint withLocation:location];
  [self.routePoints addObject:point];
  point.marker = [self.delegate addRouteMarkerAtLocation:point.location.coordinate];
  
  self.isDirty = true;
}


-(void) clear
{
  if ([self.routePoints count])
  {
    [self saveToFile];
  }
  [self hideFromMap];
  [self.routePoints removeAllObjects];
  self.filePath = nil;
}

-(void) showOnMap
{
  if (![self.delegate respondsToSelector:@selector(addRouteMarkerAtLocation:)])
  {
    return;
  }
  for (RTMRoutePoint* point in self.points)
  {
    point.marker = [self.delegate addRouteMarkerAtLocation:point.location.coordinate];
  }
  
  self.isVisible = YES;
}

-(void) hideFromMap
{
  if (![self.delegate respondsToSelector:@selector(removeRouteMarkerAtLocation:)])
  {
    return;
  }
  
  //TODO: Optimize to use the RMMarkerManager (void)removeMarkers:(NSArray *)markers method
  for (RTMRoutePoint* point in self.points)
  {
    [self.delegate removeRouteMarkerAtLocation:point.marker];
    point.marker = nil;
  }
  
  self.isVisible = NO;
}

#pragma mark - Serialization

- (void)saveToFile
{
  if ( ! self.isDirty
      || [self.routePoints count] == 0)
  {
    return;
  }
  
  BOOL result = [NSKeyedArchiver archiveRootObject:self.routePoints toFile:self.filePath];
  if (result)
  {
    NSLog(@"Route saved as: \"%@\"", self.filePath);
    self.isDirty = false;
  }
  else
  {
    NSLog(@"Route saving failed.");
  }
}


@end
