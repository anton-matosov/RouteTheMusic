//
//  NKMapView.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKMapView.h"
#import "NKFactory.h"

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wincomplete-implementation"
#pragma clang diagnostic ignored "-Wobjc-protocol-property-synthesis"
#pragma clang diagnostic ignored "-Wprotocol"

@implementation NKMapView

- (UIView<NKMapViewProtocol>*) mapView
{
  if ( ! _mapView) {
    _mapView = [[NKFactory instance] createMapView];
    [_mapView setAutoresizingMask:( UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight )];
  }
  return _mapView;
}

- (void) awakeFromNib
{
  [super awakeFromNib];
  [self initialize];
}

- (id)initWithFrame:(CGRect)frame
{
  self = [super initWithFrame:frame];
  if (self) {
    [self initialize];
  }
  return self;
}

- (void)initialize
{
  [self setAutoresizesSubviews:YES];
  
  [self.mapView setFrame:self.bounds];
  [self insertSubview:self.mapView atIndex:0];
}

- (void)forwardInvocation:(NSInvocation *)anInvocation
{
  if ([self.mapView respondsToSelector:[anInvocation selector]])
  {
    [anInvocation invokeWithTarget:self.mapView];
  }
  else
  {
    [super forwardInvocation:anInvocation];
  }
}
#pragma clang diagnostic pop

@end
