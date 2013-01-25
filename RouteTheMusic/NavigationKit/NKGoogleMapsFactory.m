//
//  NKGoogleMapsFactory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKGoogleMapsFactory.h"
#import "NKMapViewMapKit.h"
#import "NKStdGeocoder.h"

@implementation NKGoogleMapsFactory

- (UIView<NKMapViewProtocol>*) createMapView
{
  return [NKMapViewMapKit new];
}

- (id<NKGeocoderProtocol>) createGeocoder
{
  return [NKStdGeocoder new];
}

- (NKFactoryType) type
{
  return NKFactoryGoogleMapsType;
}

@end