//
//  NKMapViewMapKit.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/16/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKMapViewMapKit.h"

@implementation NKMapViewMapKit

-(void) awakeFromNib
{
  [super awakeFromNib];
}

-(void) addAnnotation:(NKAnnotation*)annotation
{
  [super addAnnotation:annotation];
}

-(void) moveAnnotation:(NKAnnotation*)annotation toPosition:(CLLocationCoordinate2D)position
{
  //MapKit uses KVO notifications to update the positions
  //So simple assignment to the annotation should be enough
  //WARNING - NKAnnotation implementer should have KVO enabled setter implementation.
  annotation.coordinate = position;
}

-(void) removeAnnotation:(NKAnnotation*)annotation
{
  [super removeAnnotation:annotation];
}

-(void) setCenterCoordinate:(CLLocationCoordinate2D)coordinate
{
  [super setCenterCoordinate:coordinate animated:YES];
}

- (void) setUserTrackingMode:(MKUserTrackingMode)userTrackingMode
{
  [super setUserTrackingMode:userTrackingMode animated:YES];
}

@end
