//
//  NKMapKitFactory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKMapKitFactory.h"
#import "NKMapViewMapKit.h"

@implementation NKMapKitFactory

- (UIView<NKMapViewProtocol>*) createMapView
{
  return [NKMapViewMapKit new];
}

- (NKFactoryType) type
{
  return NKFactoryMapKitType;
}

@end
