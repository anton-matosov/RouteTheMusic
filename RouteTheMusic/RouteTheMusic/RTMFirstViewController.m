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
#include "RTMConfig.h"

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

#pragma mark View Load/Unload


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
    // [self addMarkerAt:markerPosition];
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
