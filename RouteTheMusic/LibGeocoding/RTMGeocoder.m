//
//  RTMGeocoder.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/25/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMGeocoder.h"
#import "NKFactory.h"

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wincomplete-implementation"
#pragma clang diagnostic ignored "-Wobjc-protocol-property-synthesis"
#pragma clang diagnostic ignored "-Wprotocol"

@interface RTMGeocoder()

@property (strong, nonatomic) id<NKGeocoderProtocol> geocoder;

@end

@implementation RTMGeocoder

- (id<NKGeocoderProtocol>) geocoder
{
  if ( ! _geocoder) {
    _geocoder = [[NKFactory instance] createGeocoder];
  }
  return _geocoder;
}

- (void)forwardInvocation:(NSInvocation *)anInvocation
{
  if ([self.geocoder respondsToSelector:[anInvocation selector]])
  {
    [anInvocation invokeWithTarget:self.geocoder];
  }
  else
  {
    [super forwardInvocation:anInvocation];
  }
}

@end


#pragma clang diagnostic pop

