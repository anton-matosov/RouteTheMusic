//
//  RTMMapViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMMapViewController.h"
#import "RMCloudMadeMapSource.h"
#import "RTMAutoHideController.h"
#import "RTMConfig.h"
#import "RTMSearchResultsTableViewController.h"
#import "RTMRouteTracer.h"

@interface RTMMapViewController ()<RTMCurrentLocationNotifications>

@property (strong, nonatomic) RTMAutoHideController* autoHideController;
@property (strong, nonatomic) RTMSearchResultsTableViewController* searchResults;
@property (strong, nonatomic) RTMRouteTracer* routeTracer;

@end

@implementation RTMMapViewController

#pragma mark - Properties setters/getters

-(RTMCurrentLocation*) currentLocation
{
  if ( ! _currentLocation)
  {
    _currentLocation = [[RTMCurrentLocation alloc] init];
    _currentLocation.delegate = self;
  }
  
  return _currentLocation;
}


-(RTMAutoHideController*) autoHideController
{
  if ( ! _autoHideController)
  {
    _autoHideController = [[RTMAutoHideController alloc] init];
  }
  
  return _autoHideController;
}

-(RTMSearchResultsTableViewController*) searchResults
{
  if (!_searchResults)
  {
    _searchResults = [self.storyboard instantiateViewControllerWithIdentifier:@"SearchResultsViewController"];
    _searchResults.currentLocation = self.currentLocation;
    _searchResults.delegate = self;
  }
  
  return _searchResults;
}

-(RTMRouteTracer*) routeTracer
{
  if (!_routeTracer) {
    _routeTracer = [RTMRouteTracer new];
  }
  
  return _routeTracer;
}

#pragma mark - Other callbacks

- (void)didReceiveMemoryWarning
{
  [self.mapView didReceiveMemoryWarning];
  
	// Releases the view if it doesn't have a superview.
  [super didReceiveMemoryWarning];
}

#pragma mark - View Load/Unload

-(void)viewDidLoad
{
  [super viewDidLoad];
  (void)self.currentLocation; //initialize ASAP to get current location
  self.autoHideController.animatedView = self.searchBar;
  self.tabBarController.delegate = self;

  self.searchResults.searchBar = self.searchBar;
  self.searchBar.delegate =  self.searchResults;
  self.searchDisplayController.searchResultsDataSource = self.searchResults;
  self.searchDisplayController.searchResultsDelegate = self.searchResults;
  self.searchDisplayController.delegate = self.searchResults;
  
	// init CloudMade tilesourse
	id cmTilesource = [[RMCloudMadeMapSource alloc] initWithAccessKey:apiKey styleNumber:1];
	
	// have to initialize the RMMapContents object explicitly if we want it to use a particular tilesource
	(void)[[RMMapContents alloc] initWithView:self.mapView tilesource: cmTilesource];
	
	[self.mapView.contents setZoom: defaultZoomLevel];
  
  self.currentLocationMarker =
  [[RTMMapMarker alloc] initWithMapView:self.mapView
                           withLocation:self.currentLocation
                              withImage:[UIImage imageNamed:@"Current_Location.png"]
                        withAnchorPoint:CGPointMake(.5, .5)];
  self.currentLocationMarker.autoFollowOnMap = NO;
  
  self.routeTracer.route.delegate = self;
  self.currentLocation.delegate = self.routeTracer;
  [self.routeTracer.route showOnMap];
}

-(void)tabBarController:(UITabBarController *)tabBarController
didSelectViewController:(UIViewController *)viewController
{
  if (viewController == self)
  {
    [self.currentLocation geodecodeCurrentLocation];
    [self.currentLocationMarker centerMapOnThisMarker];
  }
}


- (void)viewDidUnload {
  [self setCoordinatesLabel:nil];
  [super viewDidUnload];
}

-(void)locationChanged:(RTMCurrentLocation *)currentLocation
          fromLocation:(CLLocation *)oldLocation
{
  if (currentLocation.location.coordinate.latitude != oldLocation.coordinate.latitude
      || currentLocation.location.coordinate.longitude != oldLocation.coordinate.longitude) {
    
    [currentLocation geodecodeCurrentLocation];
  }
  
  [self updateLocationLabel:currentLocation];
}


-(void) geopositionChanged:(RTMCurrentLocation*)currentLocation
{
  [self updateLocationLabel:currentLocation];
}

-(void) updateLocationLabel:(RTMCurrentLocation*)currentLocation
{
  CMSearchParameters* geoposition = currentLocation.geoposition;
  self.coordinatesLabel.text = [NSString stringWithFormat:@"Lat: %.5f\nLong: %.5f\n%@ %@ %@ %@ %@", currentLocation.location.coordinate.latitude, currentLocation.location.coordinate.longitude,
                                STR(geoposition.house), STR(geoposition.street), STR(geoposition.postcode),
                                STR(geoposition.city), STR(geoposition.county)];
}

-(void) showLocationOnMap:(CLLocationCoordinate2D)location withName:(NSString*)name
{
  RTMMapMarker* foundLocation =
  [[RTMMapMarker alloc] initWithMapView:self.mapView
                             atPosition:location
                              withImage:[UIImage imageNamed:@"Bubble"]
                        withAnchorPoint:CGPointMake(.5, 1.)];
  
  [foundLocation centerMapOnThisMarker];
  
  [self.searchDisplayController setActive:NO animated:YES];
}

-(id) showRouteMarkerAtLocation:(CLLocationCoordinate2D) coordinate
{
  RTMMapMarker* marker =
  [[RTMMapMarker alloc] initWithMapView:self.mapView
                             atPosition:coordinate
                              withImage:[UIImage imageNamed:@"Ball"]
                        withAnchorPoint:CGPointMake(.5, 1.)];
  
  return marker;
}

-(void) hideRouteMarkerAtLocation:(RTMMapMarker*) marker
{
  [marker hideFromMap];
}

- (IBAction)clearTheTracedRoute:(UITapGestureRecognizer *)sender
{
  [self.routeTracer.route clear];
}

@end
