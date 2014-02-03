//
//  RTMMapMarker.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "NKMapViewProtocol.h"
#import <CoreLocation/CLLocation.h>
//#import <RMMarker.h>
#import "RTMCurrentLocation.h"

@interface RTMMapMarker : NSObject<RTMCurrentLocationNotifications, NKAnnotationProtocol>


-(id) initWithMapView:(id<NKMapViewProtocol>) mapView
         withLocation:(RTMCurrentLocation*) currentLocation
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;

-(id) initWithMapView:(id<NKMapViewProtocol>) mapView
           atPosition:(CLLocationCoordinate2D) position
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;

@property (nonatomic) CLLocationCoordinate2D coordinate;
@property (nonatomic) BOOL autoFollowOnMap;
@property (copy, nonatomic) NSString* title;

-(void) centerMapOnThisMarker;
-(void) hideFromMap;

@end
