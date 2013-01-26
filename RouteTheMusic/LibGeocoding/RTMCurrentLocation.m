//
//  RTMCurrentLocation.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CoreLocation/CLLocationManager.h>
#import <CoreLocation/CLLocationManagerDelegate.h>
#import <AddressBookUI/AddressBookUI.h>
#include <math.h>
#import "RTMConfig.h"
#import "RTMGeocoder.h"

#import "RTMCurrentLocation.h"

static BOOL autoGeodecodeCurrentLocation = NO;


@interface RTMCurrentLocation ()<CLLocationManagerDelegate>
{
  CLLocation* _location;
  CLPlacemark* _geoposition;
  NSMutableArray* _delegates;
}
@property (strong, nonatomic) CLLocationManager* locationManager;
@property (strong, nonatomic) RTMGeocoder* geocoder;

@end

NSString* locationKey = @"currentLocation";

@implementation RTMCurrentLocation

#pragma mark Reimplemented initializer

-(id) init
{
  self = [super init];
  if (self)
  {
    [self.locationManager startUpdatingLocation];
    
    NSUserDefaults* savedState = [NSUserDefaults standardUserDefaults];
    _location = [NSKeyedUnarchiver unarchiveObjectWithData:[savedState objectForKey:locationKey]];
    
    [[NSNotificationCenter defaultCenter]
     addObserver:self
     selector:@selector(applicationDidEnterBackground:)
     name:UIApplicationDidEnterBackgroundNotification
     object:nil];
    
    [[NSNotificationCenter defaultCenter]
     addObserver:self
     selector:@selector(applicationWillEnterForeground:)
     name:UIApplicationWillEnterForegroundNotification
     object:nil];
  }
  
  return self;
}

#pragma mark application notifications

-(void)applicationWillEnterForeground:(UIApplication *)application
{
  [self.locationManager startUpdatingLocation];
}

-(void)applicationDidEnterBackground:(UIApplication *)application
{
  [self.locationManager stopUpdatingLocation];
  
  [[NSUserDefaults standardUserDefaults]
   setObject:[NSKeyedArchiver archivedDataWithRootObject:_location] forKey:locationKey];
}

#pragma mark Properties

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
    
    _locationManager.desiredAccuracy = //kCLLocationAccuracyNearestTenMeters;
    kCLLocationAccuracyBestForNavigation;
    
  }
  return _locationManager;
}

#pragma mark Location delegate callbacks

- (void)locationManager:(CLLocationManager *)manager
    didUpdateToLocation:(CLLocation *)newLocation
           fromLocation:(CLLocation *)oldLocation
{
  _location = newLocation;
  if (!_geoposition) {
    [self geodecodeCurrentLocation];
  }
  
  for (DelegateType* delegate in _delegates)
  {
    if ([delegate respondsToSelector:@selector(locationChanged:fromLocation:)]) {
      [delegate locationChanged:self fromLocation:oldLocation];
    }
  }
}

#pragma mark - Delegate

-(void) setDelegate:(DelegateType *)delegate
{
  if (!_delegates || !delegate)
  {
    _delegates = [NSMutableArray new];
  }
  
  if (delegate) {
    [_delegates addObject: delegate];
  }
}

#pragma mark Reverse geocoding

-(RTMGeocoder*) geocoder
{
  if ( ! _geocoder)
  {
    _geocoder = [RTMGeocoder new];
  }
  return _geocoder;
}

-(CLPlacemark*) geoposition
{
  if (!_geoposition)
  {
    [self geodecodeCurrentLocation];
  }
  
  return _geoposition;
}

- (void)geodecodeCurrentLocation
{
  if ( ! autoGeodecodeCurrentLocation
      || self.geocoder.geocoding) {
    return;
  }
    NSLog(@"Reverse-geocoding started");
  
  [self.geocoder reverseGeocodeLocation:self.location completionHandler:^(NSArray *placemarks, NSError *error) {
    if (error) {
      NSLog(@"Failed to get reverse-geocode current location with error: %@", error);
      return;
    }
    
    [self geocoderDidFindLocations:placemarks];
  }];
}

- (void)geocoderDidFindLocations:(NSArray *) locations
{
  if (locations.count == 0) {
    NSLog(@"Shit happened. didFindLocations called, but with the empty locations array...");
    return;
  }
  
  CLPlacemark* geocodedLocation = [locations objectAtIndex:0];
  
  BOOL changed = ! [_geoposition isEqual:geocodedLocation];
  
  if (changed)
  {
    _geoposition = geocodedLocation;
    
    for (DelegateType* delegate in _delegates)
    {
      if ([delegate respondsToSelector:@selector(geopositionChanged:)]) {
        [delegate geopositionChanged:self];
      }
    }
    NSLog(@"Current geocoded location: %@", ABCreateStringWithAddressDictionary(_geoposition.addressDictionary, YES));
  }
  
}

@end
