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
#include <math.h>
#import "CMGeocoder.h"
#import "CMLocation.h"
#import "RTMConfig.h"

@interface RTMCurrentLocation ()<CLLocationManagerDelegate, CMGeocoderDelegate>
{
  CLLocation* _location;
  CMSearchParameters* _geoposition;
  
  NSMutableArray* _delegates;
}
@property (strong, nonatomic) CLLocationManager* locationManager;
@property (strong, nonatomic) CMGeocoder* geocoder;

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
    [delegate locationChanged:self];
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

-(CMGeocoder*) geocoder
{
  if ( ! _geocoder)
  {
    _geocoder = [CMGeocoder geocoderWithApikey:apiKey];
    _geocoder.delegate = self;
    
    CMGeosearchRequestParams * searchParams = [[CMGeosearchRequestParams alloc] init];
    searchParams.returnResults = 1;
    searchParams.skip = 0;
    searchParams.returnGeometry = NO;
    searchParams.returnLocation = YES;
    searchParams.bbox = BoundingBoxZero;
    searchParams.bboxOnly = NO;
    searchParams.distance = 1000;
    
    _geocoder.requestParameters = searchParams;
  }
  return _geocoder;
}

-(CMSearchParameters*) geoposition
{
  if (!_geoposition)
  {
    _geoposition = [CMSearchParameters new];

    [self geodecodeCurrentLocation];
  }
  
  return _geoposition;
}

- (void)geodecodeCurrentLocation
{
  NSLog(@"Reverse-geocoding started");
  if (!_geoposition)
  {
    _geoposition = [CMSearchParameters new];
  }
  
  [self.geocoder findObjects:@"address" aroundCoordinate:self.location.coordinate];
}

- (void)geocoder:(CMGeocoder *) geocoder didFailWithError:(NSError *) error
{
  NSLog(@"Failed to get reverse-geocode current location with error: %@", error);
}

- (void)geocoder:(CMGeocoder *) geocoder didFindLocations:(NSArray *) locations
{
  CMLocation* geocodedLocation = [locations objectAtIndex:0];
  
  _geoposition.city = geocodedLocation.city;
  _geoposition.country = geocodedLocation.country;
  _geoposition.county = geocodedLocation.county;
  _geoposition.postcode = geocodedLocation.postcode;
  _geoposition.street = geocodedLocation.street;
  _geoposition.house = geocodedLocation.house;
  
  
  NSLog(@"Current geocoded location: %@ %@ %@ %@", _geoposition.house, _geoposition.street, _geoposition.city, _geoposition.country);
}

@end
