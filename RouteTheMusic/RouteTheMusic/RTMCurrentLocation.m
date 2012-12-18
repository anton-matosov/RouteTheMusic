//
//  RTMCurrentLocation.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMCurrentLocation.h"
#import <CoreLocation/CLLocationManager.h>
#import <CoreLocation/CLLocationManagerDelegate.h>

@interface RTMCurrentLocation ()<CLLocationManagerDelegate>
{
  CLLocation* _location;
}
@property (strong, nonatomic) CLLocationManager* locationManager;

@end

@implementation RTMCurrentLocation

-(id) init
{
  self = [super init];
  if (self)
  {
    [self.locationManager startUpdatingLocation];
    _location = self.locationManager.location;
  }
  
  return self;
}

-(CLLocation*) location
{
  return _location;
}

-(CLLocationManager*) locationManager
{
  if ( ! _locationManager)
  {
    _locationManager = [CLLocationManager new];
    _locationManager.delegate = self;

    _locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters;
                                      //kCLLocationAccuracyBestForNavigation;
    
  }
  return _locationManager;
}

- (void)locationManager:(CLLocationManager *)manager
    didUpdateToLocation:(CLLocation *)newLocation
           fromLocation:(CLLocation *)oldLocation
{
  _location = newLocation;
  [self.delegate locationChanged:self];
}


@end
