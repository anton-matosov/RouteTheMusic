//
//  NKMapView.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/15/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLLocation.h>
#import "NKAnnotationProtocol.h"

@protocol NKMapView <NSObject>

@required
-(void) addAnnotation:(NKAnnotation*)annotation;
-(void) moveAnnotation:(NKAnnotation*)annotation toPosition:(CLLocationCoordinate2D)position;
-(void) removeAnnotation:(NKAnnotation*)annotation;

@property (nonatomic) CLLocationCoordinate2D centerCoordinate;

@end