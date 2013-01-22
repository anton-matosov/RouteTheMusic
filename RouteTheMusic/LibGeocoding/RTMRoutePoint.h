//
//  RTMRoutePoint.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLLocation.h>

@interface RTMRoutePoint : NSObject

@property (nonatomic) CLLocationCoordinate2D coordinate;
@property (strong, nonatomic) id marker;

+(RTMRoutePoint*) withCoordinate:(CLLocationCoordinate2D) coordinate;

@end
