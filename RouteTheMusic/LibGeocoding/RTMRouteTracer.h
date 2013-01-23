//
//  RTMRouteTracer.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "RTMCurrentLocation.h"
#import "RTMRoute.h"

@interface RTMRouteTracer : NSObject<RTMCurrentLocationNotifications>

-(void) locationChanged:(RTMCurrentLocation*)currentLocation fromLocation:(CLLocation *)oldLocation;

@property (strong, nonatomic) RTMRoute* route;
@property (nonatomic) BOOL enabled;

- (void)clear;

@end
