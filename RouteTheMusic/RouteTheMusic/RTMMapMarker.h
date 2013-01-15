//
//  RTMMapMarker.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLLocation.h>
#import <RMMarker.h>
#import <RMMapView.h>
#import "RTMCurrentLocation.h"

@interface RTMMapMarker : NSObject<RTMCurrentLocationNotifications>


-(id) initWithMapView:(RMMapView*) mapView
         withLocation:(RTMCurrentLocation*) currentLocation
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;

-(id) initWithMapView:(RMMapView*) mapView
           atPosition:(CLLocationCoordinate2D) position
            withImage:(UIImage*) image
      withAnchorPoint:(CGPoint) anchorPoint;

@property (nonatomic) CLLocationCoordinate2D position;
@property (strong, nonatomic) RMMarker* marker;
@property (nonatomic) BOOL autoFollowOnMap;

-(void) centerMapOnThisMarker;
-(void) hideFromMap;

@end
