//
//  RTMMapViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMMapViewController.h"
#import "RMCloudMadeMapSource.h"
#import "RTMConfig.h"

@implementation RTMMapViewController

-(RTMCurrentLocation*) currentLocation
{
  if ( ! _currentLocation)
  {
    _currentLocation = [[RTMCurrentLocation alloc] init];
  }
  
  return _currentLocation;
}

- (void)didReceiveMemoryWarning
{
  [self.mapView didReceiveMemoryWarning];
  
	// Releases the view if it doesn't have a superview.
  [super didReceiveMemoryWarning];
}

#pragma mark View Load/Unload

-(void)viewDidLoad
{
  [super viewDidLoad];
  
	// init CloudMade tilesourse
	id cmTilesource = [[RMCloudMadeMapSource alloc] initWithAccessKey:apiKey styleNumber:1];
	
	// have to initialize the RMMapContents object explicitly if we want it to use a particular tilesource
	(void)[[RMMapContents alloc] initWithView:self.mapView tilesource: cmTilesource];
	
	[self.mapView.contents setZoom: defaultZoomLevel];
  
  self.currentLocationMarker =
  [[RTMMapMarker alloc] initWithMapView:self.mapView
                           withLocation:self.currentLocation
                              withImage:[UIImage imageNamed:@"current-location-blue.png"]
                        withAnchorPoint:CGPointMake(.5, .5)];

  [self.currentLocationMarker showOnMap];
  self.currentLocationMarker.autoMove = YES;
  
  /*
	CLLocationCoordinate2D initLocation = self.locationManager.location.coordinate;
	
	// point map to location and set apropriate zoom
	[self.mapView moveToLatLong: initLocation];
  
  self.currentLocation = [self addMarkerAt:initLocation];
  
  [self.locationManager startUpdatingLocation];
*/
}


@end
