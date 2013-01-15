//
//  RTMMapMarker.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMMapMarker.h"
#import <RMMarkerManager.h>

@interface RTMMapMarker ()

@property (weak, nonatomic) RMMapView* mapView;
@property (nonatomic) BOOL singleShotUpdate;

@end

@implementation RTMMapMarker


-(id) initWithMapView:(RMMapView*) mapView
         withLocation:(RTMCurrentLocation*) currentLocation
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint
{
  self = [self initWithMapView:mapView
                    atPosition:currentLocation.location.coordinate
                     withImage:image
               withAnchorPoint:anchorPoint];
  
  if (self)
  {
    self.singleShotUpdate = YES;
    currentLocation.delegate = self;
    self.position = currentLocation.location.coordinate;
  }
  
  return self;
}

-(id) initWithMapView:(RMMapView*) mapView
           atPosition:(CLLocationCoordinate2D) position
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;
{
  self = [self init];
  if ( ! self) {
    return self;
  }
  
  self.position = position;
  self.mapView = mapView;
  self.marker = [[RMMarker alloc] initWithUIImage:image anchorPoint:anchorPoint];
  [mapView.contents.markerManager addMarker:self.marker AtLatLong:position];
  self.marker.data = self;
  
  return self;
}

-(void)locationChanged:(RTMCurrentLocation *)currentLocation fromLocation:(CLLocation *)oldLocation
{
  self.position = currentLocation.location.coordinate;
}

-(void)setPosition:(CLLocationCoordinate2D)position
{
  _position = position;
  if (self.marker)
  {
    [self.mapView.contents.markerManager moveMarker:self.marker AtLatLon:position];
  }
  
  if (self.autoFollowOnMap || self.singleShotUpdate)
  {
    [self centerMapOnThisMarker];
    self.singleShotUpdate = NO;
  }
}

-(void) centerMapOnThisMarker
{
  [self.mapView moveToLatLong:self.position];
}

-(void) hideFromMap
{
  [self.mapView.contents.markerManager removeMarker:self.marker];
}

@end
