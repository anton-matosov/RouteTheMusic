//
//  RTMSearchResultsTableViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/20/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMSearchResultsTableViewController.h"
#import "RTMConfig.h"
#import "CMLocation.h"
#import "CESearchHistoryDataSource.h"
#import <CoreLocation/CLPlacemark.h>
#import <AddressBookUI/AddressBookUI.h>
#import "CMGeocoder.h"
#import "RTMCloudMadeConfig.h"

@interface RTMSearchResultsTableViewController () <CMGeocoderDelegate>

enum DisplayMode {displayHistory, displaySearchResults};

@property (nonatomic) enum DisplayMode displayMode;
@property (strong, nonatomic) CESearchHistoryDataSource* searchHistory;
@property (strong, nonatomic) NSArray* searchResult;
@property (strong, nonatomic) CMGeocoder* geocoder;

@end

@implementation RTMSearchResultsTableViewController

static NSString *cellReuseIdentifier = @"SearchResultsTableView_CellId";

#pragma mark - UIKit view related stuff

- (id)initWithStyle:(UITableViewStyle)style
{
  self = [super initWithStyle:style];
  if (self) {
    [self doInit];
  }
  return self;
}

-(void)awakeFromNib
{
  [self doInit];
}

-(void)doInit
{
  self.displayMode = displayHistory;
}

- (void)viewDidLoad
{
  [super viewDidLoad];
  
  self.clearsSelectionOnViewWillAppear = YES;
  self.navigationItem.rightBarButtonItem = self.editButtonItem;
}

- (void)didReceiveMemoryWarning
{
  [super didReceiveMemoryWarning];
  // Dispose of any resources that can be recreated.
}

#pragma mark - Properties

-(NSArray*) searchResult
{
  if (!_searchResult)
  {
    _searchResult = [NSMutableArray new];
  }
  
  return _searchResult;
}

-(RTMCurrentLocation*) currentLocation
{
  if ( ! _currentLocation)
  {
    _currentLocation = [RTMCurrentLocation new];
  }
  
  return _currentLocation;
}

-(CMGeocoder*) geocoder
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

-(CESearchHistoryDataSource*) searchHistory
{
  if (!_searchHistory)
  {
    _searchHistory = [CESearchHistoryDataSource new];
  }
  
  return _searchHistory;
}

-(void) setDisplayMode:(enum DisplayMode)newValue
{
  if (_displayMode != newValue)
  {
    _displayMode = newValue;
    
    switch (newValue)
    {
      case displayHistory:
        self.tableView.dataSource = self.searchHistory;
        self.searchDisplayController.searchResultsDataSource = self.searchHistory;
        break;
        
      case displaySearchResults:
        self.tableView.dataSource = self;
        self.searchDisplayController.searchResultsDataSource = self;
        break;
        
      default:
        [NSException raise:@"Ivalid DisplayMode" format:@"DisplayMode new value %i", newValue];
        break;
    }
    [self.tableView reloadData];
    [self.searchDisplayController.searchResultsTableView reloadData];
  }
}

#pragma mark - Display controller delegate (filtering)

- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchString:(NSString *)searchString
{
  //  scope = [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:[self.searchDisplayController.searchBar selectedScopeButtonIndex]];
  
  [self.searchHistory filterHistoryByMask:searchString];
  self.displayMode = displayHistory;
  
  // Return YES to cause the search result table view to be reloaded.
  return YES;
}

- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchScope:(NSInteger)searchOption
{
//  [self filterContentForSearchText:[self.searchDisplayController.searchBar text] scope:
//   [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:searchOption]];

  // Return YES to cause the search result table view to be reloaded.
  return YES;
}


#pragma mark - Search results collection

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
  NSLog(@"Search was started");
  [UIApplication sharedApplication].networkActivityIndicatorVisible = YES;
  
  //TODO: use "Free form address search"
  //http://developers.cloudmade.com/projects/show/geocoding-http-api
  //Allows you to find any address present in CloudMade’s databases. Address coverage varies by region and all address search services are rated “Alpha” services.
  
  //[self.geocoder findObjectsWithName:searchBar.text type:@"address" aroundPoint:self.currentLocation.location.coordinate];// - doen't work
  
  [self.geocoder findWithQuery:searchBar.text];
  //[self.geocoder findObjects:searchBar.text aroundCoordinate:self.currentLocation.location.coordinate];// - doen't work
  //[self.geocoder findWithGeosearchParamaters:[self decodeAddress:searchBar.text] ];// - doen't work
  
  [self.searchHistory addEntryToHistory:searchBar.text];
}

- (void)searchBarCancelButtonClicked:(UISearchBar *) searchBar
{
  [self.searchHistory filterHistoryByMask:nil];
  self.displayMode = displayHistory;
}

-(CMSearchParameters*) decodeAddress:(NSString*)fullAddress
{
  //CMSearchParameters* address = [CMSearchParameters new];
  
  return self.currentLocation.geoposition;
}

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

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
  return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
  return self.searchResult.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  RTMSearchResultCell *cell = [self.tableView dequeueReusableCellWithIdentifier:cellReuseIdentifier];
  
  CMLocation* location = [self.searchResult objectAtIndex:indexPath.row];
  [self formatLocationAddress:location forTableCell:cell];
  
  return cell;
}

-(void) formatLocationAddress:(CMLocation*)location forTableCell:(RTMSearchResultCell*) cell
{
  CLLocationCoordinate2D coordinate = location.coordinate;
  CLLocation* clLocation = [[CLLocation alloc] initWithLatitude:coordinate.latitude longitude:coordinate.longitude];
  CLLocationDistance distance = [self.currentLocation.location distanceFromLocation:clLocation];
  
  NSString* address = [NSString stringWithFormat:@"%@ %@ %@ %@ %@", STR(location.house), STR(location.street), STR(location.postcode), STR(location.city), STR(location.county)];
  NSString* distanceString = [NSString stringWithFormat:@"%.1f km", distance / 1000];
  if ([location.name compare:location.house] == NSOrderedSame) {
    cell.name.text = address;
    cell.location.text = distanceString;
  } else {
    cell.name.text = location.name;
    cell.location.text = [NSString stringWithFormat:@"%@. %@", distanceString, address];
  }
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
  return self.tableView.rowHeight;
}

/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */

/*
 // Override to support editing the table view.
 - (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
 {
 if (editingStyle == UITableViewCellEditingStyleDelete) {
 // Delete the row from the data source
 [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
 }
 else if (editingStyle == UITableViewCellEditingStyleInsert) {
 // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
 }
 }
 */

/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath
 {
 }
 */

/*
 // Override to support conditional rearranging of the table view.
 - (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
 {
 // Return NO if you do not want the item to be re-orderable.
 return YES;
 }
 */

#pragma mark - Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
  if (self.displayMode == displayHistory) {
    self.searchBar.text = [self.searchHistory historyEntryAtIndex:indexPath.row];
    [self.searchBar becomeFirstResponder];
    return;
  }
  
  CMLocation* location  = [self.searchResult objectAtIndex:indexPath.row];
  [self.delegate showLocationOnMap:location.coordinate withName:location.name];
}

@end
