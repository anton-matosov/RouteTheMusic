//
//  NKMapLocationButton.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/26/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKMapLocationButton.h"
#import <QuartzCore/CALayer.h>
#import <Foundation/NSKeyValueObserving.h>

@interface NKMapLocationButton()

@property (nonatomic) MKUserTrackingMode userTrackingMode;

@end

@implementation NKMapLocationButton

static NSString* userTrackingModeKeyPath = @"userTrackingMode";

#pragma mark - Initialization routines

- (void)awakeFromNib
{
  NSAssert(self.buttonType == UIButtonTypeCustom, @"Button type should be UIButtonTypeCustom");
 
  [self setTitle:@"" forState:UIControlStateNormal];
  [self setButtonTouchableSize:CGSizeMake(44, 44)];
  [self setupStateImages];
  
  [self addTarget:self action:@selector(switchUserTrackingMode) forControlEvents:UIControlEventTouchUpInside];
  [self setCurrentTrackingModeImage];
}

- (void)setupStateImages
{
  UIImage *buttonImage = [self loadBackgroundImageForState:@"Normal"];
  UIImage *buttonImageHighlight = [self loadBackgroundImageForState:@"Highlight"];
  
  [self setBackgroundImage:buttonImage forState:UIControlStateNormal];
  [self setBackgroundImage:buttonImageHighlight forState:UIControlStateHighlighted];
}

- (UIImage*)loadBackgroundImageForState:(NSString*)stateName
{
  UIImage *buttonImage = [UIImage imageNamed:[NSString stringWithFormat:@"LocationButton%@.png", stateName]];
  
  UIEdgeInsets defaultInsets = UIEdgeInsetsMake(17, 5, 18, 6);
  return [buttonImage resizableImageWithCapInsets:defaultInsets];
}

#pragma mark - MapView delegate setter

-(void) setMapView:(NSObject<NKMapViewProtocol> *)newValue
{
  if (_mapView != newValue)
  {
    [self removeUserTrackingModeObserver];
    
    _mapView = newValue;
    
    [self registerUserTrackingModeObserver];
    
    self.userTrackingMode = newValue.userTrackingMode;
  }
}

- (void)removeUserTrackingModeObserver
{
  [self.mapView removeObserver:self forKeyPath:userTrackingModeKeyPath];
}

- (void)registerUserTrackingModeObserver
{
  [self.mapView addObserver:self
            forKeyPath:userTrackingModeKeyPath
               options:(NSKeyValueObservingOptionNew)
               context:NULL];
}

#pragma mark - User Tracking Mode changes handling

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context
{
  if (self.mapView == object
      && [keyPath isEqualToString:userTrackingModeKeyPath])
  {
    self.userTrackingMode = self.mapView.userTrackingMode;
  }
}

- (IBAction)switchUserTrackingMode
{
  self.userTrackingMode = [self getNextTrackingMode:self.userTrackingMode];
}

- (MKUserTrackingMode) getNextTrackingMode:(MKUserTrackingMode)userTrackingMode
{
  static const MKUserTrackingMode nextMode[] = {
    MKUserTrackingModeFollow,
    MKUserTrackingModeFollowWithHeading,
    MKUserTrackingModeNone
  };
  
  return nextMode[userTrackingMode];
}

-(void) setUserTrackingMode:(MKUserTrackingMode)newValue
{
  if (_userTrackingMode != newValue) {
    _userTrackingMode = newValue;
    
    [self setCurrentTrackingModeImage];
    self.mapView.userTrackingMode = newValue;
  }
}

- (void) setCurrentTrackingModeImage
{
  UIImage* image = [UIImage imageNamed:[self imageNameForTrackingMode:self.userTrackingMode]];
  [self setImage:image forState:UIControlStateNormal];
}

- (NSString*) imageNameForTrackingMode:(MKUserTrackingMode)userTrackingMode
{
  static NSArray* trackingModeImageNames;
  
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    trackingModeImageNames = [NSArray arrayWithObjects:
                              @"LocationDisabled.png",
                              @"LocationEnabled.png",
                              @"LocationHeadingEnabled.png",
                              nil];
  });
  
  return [trackingModeImageNames objectAtIndex:userTrackingMode];
}

@end
