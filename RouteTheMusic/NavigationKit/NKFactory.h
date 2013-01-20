//
//  NKFactory.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "NKMapViewProtocol.h"

typedef enum _NKFactoryType {
  NKFactoryUnknownType = 0,
  NKFactoryMapKitType = 1,
  NKFactoryGoogleMaps = 2
} NKFactoryType;

@protocol NKFactoryProtocol <NSObject>

@required
- (UIView<NKMapViewProtocol>*) createMapView;

@optional

- (NKFactoryType) type;

@end

@interface NKFactory : NSObject

+ (id<NKFactoryProtocol>) instance;
+ (void) configureWithInstance:(id<NKFactoryProtocol>) instance;

@end