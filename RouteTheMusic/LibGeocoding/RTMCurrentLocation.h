//
//  RTMCurrentLocation.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLLocation.h>
#import "CMSearchParameters.h"

@class RTMCurrentLocation;
@protocol RTMCurrentLocationNotifications <NSObject>

@optional
-(void) locationChanged:(RTMCurrentLocation*)currentLocation fromLocation:(CLLocation *)oldLocation;
-(void) geopositionChanged:(RTMCurrentLocation*)currentLocation;

@end

@interface RTMCurrentLocation : NSObject

typedef NSObject<RTMCurrentLocationNotifications> DelegateType;

@property (weak, nonatomic) DelegateType* delegate;
@property (strong, readonly, nonatomic) CLLocation* location;
@property (strong, readonly, nonatomic) CMSearchParameters* geoposition;

- (void)geodecodeCurrentLocation;

@end
