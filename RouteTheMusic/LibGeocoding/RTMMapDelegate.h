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

#pragma mark - Named Locations markers
-(RTMMapMarker*) showLocationOnMap:(CLLocationCoordinate2D)location withName:(NSString*)name;

#pragma mark - Route markers
-(id) showRouteMarkerAtLocation:(CLLocationCoordinate2D) coordinate;
-(void) hideRouteMarkerAtLocation:(id) marker;

@end
