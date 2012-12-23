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

@interface RTMMapViewController ()<RTMCurrentLocationNotifications>

@property (strong, nonatomic) RTMAutoHideController* autoHideController;
@property (strong, nonatomic) RTMSearchResultsTableViewController* searchResults;

@end

@implementation RTMMapViewController

#pragma mark Properties setters/getters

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
  }
  
  return _searchResults;
}

#pragma mark Other callbacks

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
  (void)self.currentLocation; //initialize ASAP to get current location
  self.autoHideController.animatedView = self.searchBar;
  self.tabBarController.delegate = self;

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
                              withImage:[UIImage imageNamed:@"current-location-blue.png"]
                        withAnchorPoint:CGPointMake(.5, .5)];
}

-(void)tabBarController:(UITabBarController *)tabBarController
didSelectViewController:(UIViewController *)viewController
{
  if (viewController == self)
  {
    [self.currentLocationMarker showOnMap];
  }
}


- (void)viewDidUnload {
  [self setCoordinatesLabel:nil];
  [super viewDidUnload];
}

-(void)locationChanged:(RTMCurrentLocation *)currentLocation
{
  self.coordinatesLabel.text = [NSString stringWithFormat:@"%.5f %.5f", currentLocation.location.coordinate.latitude, currentLocation.location.coordinate.longitude];
}
@end
