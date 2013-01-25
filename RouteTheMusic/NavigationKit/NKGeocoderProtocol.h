//
//  NKGeocoderProtocol.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/24/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CLRegion.h>
#import <CoreLocation/CLLocation.h>
#import <CoreLocation/CLGeocoder.h>

// geocoding handler, CLPlacemarks are provided in order of most confident to least confident
typedef CLGeocodeCompletionHandler NKGeocodeCompletionHandler;

@protocol NKGeocoderProtocol <NSObject>

@property (nonatomic, readonly, getter=isGeocoding) BOOL geocoding;

// reverse geocode requests
- (void)reverseGeocodeLocation:(CLLocation *)location completionHandler:(CLGeocodeCompletionHandler)completionHandler;

// forward geocode requests
// geocodeAddressDictionary:completionHandler: takes an address dictionary as defined by the AddressBook framework.
// You can obtain an address dictionary from an ABPerson by retrieving the kABPersonAddressProperty property.
// Alternately, one can be constructed using the kABPersonAddress* keys defined in <AddressBook/ABPerson.h>.

- (void)geocodeAddressDictionary:(NSDictionary *)addressDictionary completionHandler:(NKGeocodeCompletionHandler)completionHandler;
- (void)geocodeAddressString:(NSString *)addressString completionHandler:(NKGeocodeCompletionHandler)completionHandler;
- (void)geocodeAddressString:(NSString *)addressString inRegion:(CLRegion *)region completionHandler:(NKGeocodeCompletionHandler)completionHandler;

- (void)cancelGeocode;

@end
