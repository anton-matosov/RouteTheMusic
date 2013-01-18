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
  
  self.showsUserLocation = YES;
  self.userTrackingMode = MKUserTrackingModeFollowWithHeading;
}

-(void) addAnnotation:(NKAnnotation*)annotation
{
  [super addAnnotation:annotation];
}

-(void) moveAnnotation:(NKAnnotation*)annotation toPosition:(CLLocationCoordinate2D)position
{
  
}

-(void) removeAnnotation:(NKAnnotation*)annotation
{
  
}

-(void) setCenterCoordinate:(CLLocationCoordinate2D)coordinate
{
  [super setCenterCoordinate:coordinate animated:YES];
}

@end
