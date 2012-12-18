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

#pragma region Location delegate callbacks

- (void)locationManager:(CLLocationManager *)manager
    didUpdateToLocation:(CLLocation *)newLocation
           fromLocation:(CLLocation *)oldLocation
{
  _location = newLocation;
  [self.delegate locationChanged:self];
}


@end
