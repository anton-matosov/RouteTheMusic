//
//  RTMRoute.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/10/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLLocation.h>
#import "RTMMapDelegate.h"

@interface RTMRoute : NSObject

@property (readonly, nonatomic) NSArray* points;

@property (strong, nonatomic) NSObject<RTMMapDelegate>* delegate;

-(void) addPoint:(CLLocation*) location;
-(void) clear;

-(void) showOnMap;
-(void) hideFromMap;

- (void)saveToFile;

@end
