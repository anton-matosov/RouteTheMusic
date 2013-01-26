//
//  RTMMapDelegate.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>

@class RTMMapMarker;

@protocol RTMMapDelegate <NSObject>

@required

#pragma mark - Map controls
- (void) centerMapOnLocation:(CLLocationCoordinate2D)location;

#pragma mark - Named Locations markers
- (RTMMapMarker*) addPinAtLocation:(CLLocationCoordinate2D)location withName:(NSString*)name;

#pragma mark - Route markers
- (id) addRouteMarkerAtLocation:(CLLocationCoordinate2D) coordinate;
- (void) removeRouteMarkerAtLocation:(id) marker;

@end
