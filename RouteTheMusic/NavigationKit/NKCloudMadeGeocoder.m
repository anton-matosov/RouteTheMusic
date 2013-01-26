//
//  NKCloudMadeGeocoder.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/26/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "NKCloudMadeGeocoder.h"
//#import "RTMCloudMadeConfig.h"

@implementation NKCloudMadeGeocoder

/*
 (CMGeocoder*) geocoder
 {
 if ( ! _geocoder)
 {
 _geocoder = [CMGeocoder geocoderWithApikey:apiKey];
 _geocoder.delegate = self;
 
 CMGeosearchRequestParams * searchParams = [[CMGeosearchRequestParams alloc] init];
 searchParams.returnResults = 20;
 searchParams.skip = 0;
 searchParams.returnGeometry = NO;
 searchParams.returnLocation =YES;
 searchParams.bbox = BoundingBoxZero;
 searchParams.distance = 6000;
 searchParams.bboxOnly = NO;
 _geocoder.requestParameters = searchParams;
 }
 return _geocoder;
 }

 //TODO: use "Free form address search"
 //http://developers.cloudmade.com/projects/show/geocoding-http-api
 //Allows you to find any address present in CloudMade’s databases. Address coverage varies by region and all address search services are rated “Alpha” services.
 
 //[self.geocoder findObjectsWithName:searchBar.text type:@"address" aroundPoint:self.currentLocation.location.coordinate];// - doen't work
 
 [self.geocoder findWithQuery:searchBar.text];
 //[self.geocoder findObjects:searchBar.text aroundCoordinate:self.currentLocation.location.coordinate];// - doen't work
 //[self.geocoder findWithGeosearchParamaters:[self decodeAddress:searchBar.text] ];// - doen't work
 
 
 - (void)geocoder:(CMGeocoder *) geocoder didFindLocations:(NSArray *) locations
 {
 NSLog(@"Search is finished %@", locations);
 
 self.searchResult = locations;
 self.displayMode = displaySearchResults;
 
 [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
 }
 
 
 - (void)geocoder:(CMGeocoder *) geocoder didFailWithError:(NSError *) error
 {
 NSLog(@"Geosearch failed with error: %@", error);
 [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
 }

 */

@end
