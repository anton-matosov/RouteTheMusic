//
//  RTMMapMarker.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMMapMarker.h"
//#import <RMMarkerManager.h>

@interface RTMMapMarker ()

@property (weak, nonatomic) id<NKMapViewProtocol> mapView;
@property (nonatomic) BOOL singleShotUpdate;

@end

@implementation RTMMapMarker


-(id) initWithMapView:(id<NKMapViewProtocol>) mapView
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
    self.coordinate = currentLocation.location.coordinate;
  }
  
  return self;
}

-(id) initWithMapView:(id<NKMapViewProtocol>) mapView
           atPosition:(CLLocationCoordinate2D) position
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;
{
  self = [self init];
  if ( ! self) {
    return self;
  }
  
  self.coordinate = position;
  self.mapView = mapView;
  
  [mapView addAnnotation:self];
  
  return self;
}

-(void)locationChanged:(RTMCurrentLocation *)currentLocation fromLocation:(CLLocation *)oldLocation
{
  self.coordinate = currentLocation.location.coordinate;
}

-(void)setCoordinate:(CLLocationCoordinate2D)coordinate
{
  _coordinate = coordinate;
  [self.mapView moveAnnotation:self toPosition:coordinate];
  
  if (self.autoFollowOnMap || self.singleShotUpdate)
  {
    [self centerMapOnThisMarker];
    self.singleShotUpdate = NO;
  }
}

-(void) centerMapOnThisMarker
{
  self.mapView.centerCoordinate =  self.coordinate;
}

-(void) hideFromMap
{
  [self.mapView removeAnnotation:self];
}

@end
