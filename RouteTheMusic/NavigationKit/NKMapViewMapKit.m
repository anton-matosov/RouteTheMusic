//
//  NKMapViewMapKit.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/16/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKMapViewMapKit.h"
#import <MapKit/MKPinAnnotationView.h>

@interface NKMapViewMapKit ()<MKMapViewDelegate>

@end

@implementation NKMapViewMapKit

- (id) init
{
  self = [super init];
  self.delegate = self;
  
  return self;
}

-(void) awakeFromNib
{
  [super awakeFromNib];
  self.delegate = self;
}

- (MKAnnotationView *)mapView:(MKMapView *)mapView viewForAnnotation:(id < MKAnnotation >)annotation
{
  if ([annotation isKindOfClass:[MKUserLocation class]])
  {
    return nil;
  }
  
  MKPinAnnotationView* pinView = [[MKPinAnnotationView alloc]
                                   initWithAnnotation:annotation reuseIdentifier:@"drop"];
  pinView.draggable = YES;
  pinView.animatesDrop = YES;
  pinView.canShowCallout = YES;
  
  return pinView;
}

-(void) addAnnotation:(NKAnnotation*)annotation
{
  [super addAnnotation:annotation];
}

-(void) moveAnnotation:(NKAnnotation*)annotation toPosition:(CLLocationCoordinate2D)position
{
  //MapKit uses KVO notifications to update the positions
  //So don't do anything here
}

-(void) removeAnnotation:(NKAnnotation*)annotation
{
  [super removeAnnotation:annotation];
}

-(void) setCenterCoordinate:(CLLocationCoordinate2D)coordinate
{
  [super setCenterCoordinate:coordinate animated:YES];
  self.userTrackingMode = MKUserTrackingModeNone;
}

- (void) setUserTrackingMode:(MKUserTrackingMode)userTrackingMode
{
  [super setUserTrackingMode:userTrackingMode animated:YES];
}

@end
