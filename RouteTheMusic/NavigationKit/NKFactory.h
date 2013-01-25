//
//  NKFactory.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "NKMapViewProtocol.h"
#import "NKGeocoderProtocol.h"

typedef enum _NKFactoryType {
  NKFactoryMapKitType = 0,
  NKFactoryGoogleMapsType = 1,
  
  NKFactoryTypeMax
} NKFactoryType;

@protocol NKFactoryProtocol <NSObject>

@required
- (UIView<NKMapViewProtocol>*) createMapView;
- (id<NKGeocoderProtocol>) createGeocoder;
- (NKFactoryType) type;

@end

@interface NKFactory : NSObject

+ (id<NKFactoryProtocol>) instance;
+ (void) configureWithInstance:(id<NKFactoryProtocol>) instance;

@end