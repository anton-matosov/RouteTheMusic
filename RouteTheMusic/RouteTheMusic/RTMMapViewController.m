//
//  RTMMapViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMMapViewController.h"
#import "RTMAutoHideController.h"
#import "RTMConfig.h"
#import "RTMSearchResultsTableViewController.h"
#import "RTMRouteTracer.h"

@interface RTMMapViewController ()<RTMCurrentLocationNotifications>

@property (strong, nonatomic) RTMAutoHideController* autoHideController;
@property (strong, nonatomic) RTMSearchResultsTableViewController* searchResults;
@property (strong, nonatomic) RTMRouteTracer* routeTracer;

@property (strong, nonatomic) NSMutableArray* droppedPins;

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

-(NSMutableArray*) droppedPins
{
  if (!_droppedPins) {
    _droppedPins = [NSMutableArray new];
  }
  
  return _droppedPins;
}

#pragma mark - Other callbacks

- (void)didReceiveMemoryWarning
{  
	// Releases the view if it doesn't have a superview.
  [super didReceiveMemoryWarning];
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
  [self.routeTracer.route saveToFile];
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
  
  self.routeTracer.route.delegate = self;
  self.currentLocation.delegate = self.routeTracer;
  [self.routeTracer.route showOnMap];
  self.routeTracer.enabled = YES;
  
  self.mapView.showsUserLocation = YES;
  self.mapView.userTrackingMode = MKUserTrackingModeFollow;
  
  [[NSNotificationCenter defaultCenter]
   addObserver:self
   selector:@selector(applicationDidEnterBackground:)
   name:UIApplicationDidEnterBackgroundNotification
   object:nil];
}

-(void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController
{
  static id lastViewController;
  if (viewController == self
      && lastViewController == self)
  {
    self.mapView.userTrackingMode = MKUserTrackingModeFollow;
    [self.currentLocation geodecodeCurrentLocation];
  }
  lastViewController = viewController;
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
  NSString* locationText = [NSString stringWithFormat:@" Latitude: %.5f\n Longitude: %.5f\n%@ %@ %@ %@ %@", currentLocation.location.coordinate.latitude, currentLocation.location.coordinate.longitude,
                                STR(geoposition.house), STR(geoposition.street), STR(geoposition.postcode),
                                STR(geoposition.city), STR(geoposition.county)];
  
  self.debugPanelText.text = locationText;
}

-(RTMMapMarker*) showLocationOnMap:(CLLocationCoordinate2D)location withName:(NSString*)name
{
  RTMMapMarker* annotation =
  [[RTMMapMarker alloc] initWithMapView:self.mapView
                             atPosition:location
                              withImage:[UIImage imageNamed:@"Bubble"]
                        withAnchorPoint:CGPointMake(.5, 1.)];
  
  annotation.title = name;
  
  return annotation;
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

- (IBAction)toggleRouteTracing:(UISwitch *)sender
{
  self.routeTracer.enabled = sender.isOn;
}

- (IBAction)clearTheTracedRoute:(UITapGestureRecognizer *)sender
{
  [self.routeTracer clear];

  [self.mapView removeAnnotations:self.droppedPins];
  [self.droppedPins removeAllObjects];
}

#pragma mark - Gestures

- (IBAction)handleLongPress:(UIGestureRecognizer *)gestureRecognizer
{
  if (gestureRecognizer.state != UIGestureRecognizerStateBegan)
    return;
  
  CGPoint touchPoint = [gestureRecognizer locationInView:self.mapView];
  CLLocationCoordinate2D touchMapCoordinate =
  [self.mapView convertPoint:touchPoint toCoordinateFromView:self.mapView];
  
  id pin = [self showLocationOnMap:touchMapCoordinate withName:@"Dropped Pin"];
  [self.droppedPins addObject:pin];
}

@end
