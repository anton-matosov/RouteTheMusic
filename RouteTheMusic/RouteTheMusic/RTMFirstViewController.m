//
//  RTMFirstViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/15/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMFirstViewController.h"
#import "RMCloudMadeMapSource.h"
#import "RMMarkerManager.h"
#import "GeocoderManager.h"
#import "Location.h"

NSString* apiKey = @"c58b66906d4e4e29b1fd1bb9685034cb";

@interface RTMFirstViewController ()

@end

@implementation RTMFirstViewController

#pragma mark Properties

-(GeocoderManager*) geocoder
{
  if ( ! _geocoder)
  {
    _geocoder = [[GeocoderManager alloc] initWithApikey:apiKey searchFor:nil];
    _geocoder.delegate = self;
  }
  return _geocoder;
}

-(CMRoutingManager*) routingManager
{
  if ( ! _routingManager)
  {
    _routingManager = [[CMRoutingManager alloc] initWithMapView:self.mapView tokenManager:[[TokenManager alloc] init]];;
    _routingManager.delegate = self;
  }
  return _routingManager;
}

-(CLLocationManager*) locationManager
{
  if ( ! _locationManager)
  {
    _locationManager = [CLLocationManager new];
    _locationManager.delegate = self;
    
    _locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters;//kCLLocationAccuracyBestForNavigation;
  }
  return _locationManager;
}

#pragma mark View Load/Unload

-(void)viewDidLoad
{
  [super viewDidLoad];
  [RMMapView class];
  self.searchBar.delegate = self;
	
  NSLog(@"View did load");
	// init CloudMade tilesourse
	id cmTilesource = [[RMCloudMadeMapSource alloc] initWithAccessKey:apiKey styleNumber:1];
	
	// have to initialize the RMMapContents object explicitly if we want it to use a particular tilesource
	id content = [[RMMapContents alloc] initWithView:self.mapView tilesource: cmTilesource];
	(void)content;
  
	//Set Map For Some initial location (by Default Sydney, Australia - RouteMe author's place)
	CLLocationCoordinate2D initLocation = self.locationManager.location.coordinate;
	// somewhere in London...
	// Web PermLink: http://maps.cloudmade.com/?lat=51.51383&lng=-0.127523&zoom=16&styleId=1&opened_tab=0
	//initLocation.longitude = -0.127523;
	//initLocation.latitude  = 51.51383;
	
	// point map to location and set apropriate zoom
	[self.mapView moveToLatLong: initLocation];
	[self.mapView.contents setZoom: 15];
  
  self.currentLocation = [self addMarkerAt:initLocation];
  
  [self.locationManager startUpdatingLocation];
}

-(RMMarker *) addMarkerAt:(CLLocationCoordinate2D) markerPosition
{
  UIImage *blueMarkerImage = [UIImage imageNamed:@"marker-bubble-azure-32.png"];
  RMMarker *newMarker = [[RMMarker alloc] initWithUIImage:blueMarkerImage anchorPoint:CGPointMake(.5, 1.)];
  [self.mapView.contents.markerManager addMarker:newMarker AtLatLong:markerPosition];
  
  return newMarker;
}

- (void)viewDidUnload {
  [self setSearchBar:nil];
  [super viewDidUnload];
}

- (void)didReceiveMemoryWarning
{
	// Releases the view if it doesn't have a superview.
  [super didReceiveMemoryWarning];
	
  [self.mapView didReceiveMemoryWarning];
}

#pragma mark Current location

- (void)locationManager:(CLLocationManager *)manager
    didUpdateToLocation:(CLLocation *)newLocation
           fromLocation:(CLLocation *)oldLocation
{
  if ( ! self.currentLocation)
  {
    self.currentLocation = [self addMarkerAt:newLocation.coordinate];
  }
  else
  {
    [self.mapView.contents.markerManager moveMarker:self.currentLocation AtLatLon:newLocation.coordinate];
  }
  
  
	[self.mapView moveToLatLong:newLocation.coordinate];
}

#pragma mark Geo-seraching

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
  NSLog(@"Search was started");
  [UIApplication sharedApplication].networkActivityIndicatorVisible = YES;
  [self.geocoder addSearchTask:[searchBar text]];
  //searchHelper.hidden = YES;
  [searchBar resignFirstResponder];
}

-(void) searchIsFinished:(NSArray*) results inBounds:(BBox*) bounds
{
  NSLog(@"Search is finished");
  [self.mapView.contents.markerManager removeMarkers];
  CLLocationCoordinate2D markerPosition;
  for(Location* location in results)
  {
    markerPosition.latitude = location.fLatitude;
    markerPosition.longitude = location.fLongitude;
    [self addMarkerAt:markerPosition];
  }
  
  if(bounds)
  {
    CLLocationCoordinate2D ne = {bounds.northernLatitude, bounds.easternLongitude};
    CLLocationCoordinate2D sw = {bounds.southernLatitude, bounds.westernLongitude};
    [self.mapView.contents zoomWithLatLngBoundsNorthEast:ne SouthWest:sw];
  }
  
  [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
}
//
//#pragma mark GeoCoderDelegate
//-(void) searchIsFinished:(NSArray*) results inBounds:(BBox*) bounds
//{
//  [self.mapView.contents.markerManager removeMarkers];
//  CLLocationCoordinate2D markerPosition;
//  if([results count])
//  {
//    Location* location = [results objectAtIndex:0];
//    if(location)
//    {
//      markerPosition.latitude = location.fLatitude;
//      markerPosition.longitude = location.fLongitude;
//      int sg = segmentedControl.selectedSegmentIndex;
//      [self.routingManager findRouteFrom:[GPSFixManager shareSingleton].gpsPosition to:markerPosition onVehicle:sg];
//    }
//  }
//  else
//  {
//    UIAlertView* alert = [[UIAlertView alloc] initWithTitle:@"" message:@"Destination couldn't be found!" delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
//    [alert show];
//  }
//  
//  // [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
//}

-(void) routeDidFind:(CMRoute*) route summary:(CMRouteSummary*) routeSummary
{
  
}

@end
