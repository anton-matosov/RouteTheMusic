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
#import <MapKit/MKUserLocation.h>
#import <MapKit/MKMapView.h> //for MKUserTrackingMode

@protocol NKMapViewProtocol <NSObject>

@required
// Annotations are models used to annotate coordinates on the map.
// Implement mapView:viewForAnnotation: on MKMapViewDelegate to return the annotation view for each annotation.
- (void) addAnnotation:(NKAnnotation*)annotation;
- (void) addAnnotations:(NSArray*)annotations;
- (void) moveAnnotation:(NKAnnotation*)annotation toPosition:(CLLocationCoordinate2D)position;
- (void) removeAnnotation:(NKAnnotation*)annotation;
- (void) removeAnnotations:(NSArray*)annotations;


- (CGPoint)convertCoordinate:(CLLocationCoordinate2D)coordinate toPointToView:(UIView *)view;
- (CLLocationCoordinate2D)convertPoint:(CGPoint)point toCoordinateFromView:(UIView *)view;
- (CGRect)convertRegion:(MKCoordinateRegion)region toRectToView:(UIView *)view;
- (MKCoordinateRegion)convertRect:(CGRect)rect toRegionFromView:(UIView *)view;

// Set to YES to add the user location annotation to the map and start updating its location
@property (nonatomic) BOOL showsUserLocation;

// centerCoordinate allows the coordinate of the region to be changed without changing the zoom level.
@property (nonatomic) CLLocationCoordinate2D centerCoordinate;

// The annotation representing the user's location
@property (nonatomic, readonly) MKUserLocation *userLocation;

@property (nonatomic) MKUserTrackingMode userTrackingMode;

@property (nonatomic) MKMapType mapType;

@end