//
//  RTMSearchResultsTableViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/20/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMSearchResultsTableViewController.h"
#import "RTMConfig.h"
#import "CESearchHistoryDataSource.h"
#import <CoreLocation/CLPlacemark.h>
#import <AddressBookUI/AddressBookUI.h>
#import "RTMGeocoder.h"
#import "CECompareMacro.h"

@interface RTMSearchResultsTableViewController ()

enum DisplayMode {displayUninitialized, displayHistory, displaySearchResults};

@property (nonatomic) enum DisplayMode displayMode;
@property (strong, nonatomic) CESearchHistoryDataSource* searchHistory;
@property (strong, nonatomic) NSArray* foundPlacemarks;
@property (strong, nonatomic) RTMGeocoder* geocoder;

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
  for (id viewController in self.tabBarController.viewControllers) {
    if ([viewController respondsToSelector:@selector(addPinAtLocation:withName:)]) {
      self.delegate = viewController;
    }
  }
  
#if DEBUG
  [self.searchHistory addEntryToHistory:@"Apple"];
  [self.searchHistory addEntryToHistory:@"Google"];
  [self.searchHistory addEntryToHistory:@"ул ленина 42 харьков"];
  [self.searchHistory addEntryToHistory:@"1 Infinite Loop"];
  [self.searchHistory addEntryToHistory:@"New York"];
  [self.searchHistory addEntryToHistory:@"London"];
  [self.searchHistory addEntryToHistory:@"Kiev"];
  [self.searchHistory addEntryToHistory:@"Харьков"];
#endif
  
  self.displayMode = displayHistory;
  
  self.clearsSelectionOnViewWillAppear = YES;
  self.navigationItem.rightBarButtonItem = self.editButtonItem;
  
  //HACK: this is the hack to workaround ugly "transition" of the searchDisplayController's tableView from left upper corner  when it is getting activated programatically for the first time. This "transition" doesn't happen when when search bar is activated via the user's touch.
  self.searchDisplayController.active = YES;
  self.searchDisplayController.active = NO;
}

- (void)scrollTableViewToHideSearchBar
{
  [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0] atScrollPosition:UITableViewScrollPositionTop animated:NO];
}

- (void)didReceiveMemoryWarning
{
  [super didReceiveMemoryWarning];
  // Dispose of any resources that can be recreated.
}

#pragma mark - Properties

-(RTMCurrentLocation*) currentLocation
{
  if ( ! _currentLocation)
  {
    _currentLocation = [RTMCurrentLocation new];
  }
  
  return _currentLocation;
}

-(RTMGeocoder*) geocoder
{
  if ( ! _geocoder)
  {
    _geocoder = [RTMGeocoder new];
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

-(void) setFoundPlacemarks:(NSArray *)newValue
{
  if (_foundPlacemarks != newValue)
  {
    CLLocation* currentLocation = self.currentLocation.location;
    _foundPlacemarks = [newValue sortedArrayWithOptions:NSSortConcurrent
                                        usingComparator:^NSComparisonResult(CLPlacemark* lhs, CLPlacemark* rhs) {
      CGFloat lhsDistance = [currentLocation distanceFromLocation:lhs.location];
      CGFloat rhsDistance = [currentLocation distanceFromLocation:rhs.location];
      if (FLOAT_EQUAL(lhsDistance, rhsDistance, 0.001))//1 metter precision
      {
        return NSOrderedSame;
      }
      else if (lhsDistance < rhsDistance)
      {
        return NSOrderedAscending;
      }
      
      return NSOrderedDescending;
    }];
  }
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
  
  [self.geocoder geocodeAddressString:searchBar.text completionHandler:^(NSArray *placemarks, NSError *error) {
    if (error)
    {
      NSLog(@"Geosearch failed with error: %@", error);
    }
    else
    {
      NSLog(@"Search is finished %@", placemarks);
      
      self.foundPlacemarks = placemarks;
      self.displayMode = displaySearchResults;
    }
    [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
  }];
  
  [self.searchHistory addEntryToHistory:searchBar.text];
}

- (void)searchBarCancelButtonClicked:(UISearchBar *) searchBar
{
  [self.searchHistory filterHistoryByMask:nil];
  self.displayMode = displayHistory;
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
  return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
  return self.foundPlacemarks.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  RTMSearchResultCell *cell = [self.tableView dequeueReusableCellWithIdentifier:cellReuseIdentifier];
  
  CLPlacemark* placemark = [self.foundPlacemarks objectAtIndex:indexPath.row];
  [self formatLocationAddress:placemark forTableCell:cell];
  
  return cell;
}

-(void) formatLocationAddress:(CLPlacemark*)placemark forTableCell:(RTMSearchResultCell*) cell
{
  CLLocationDistance distance = [self.currentLocation.location distanceFromLocation:placemark.location];
  
  NSLog(@"%@", placemark.addressDictionary);
  
  NSString* address = [self formatLocationAddress:placemark];
  NSString* distanceString = [NSString stringWithFormat:@"%.1f km", distance / 1000];
  
  cell.distance.text = distanceString;
  cell.location.text = address;
  
  if ([placemark.areasOfInterest count] == 0) {
    cell.name.text = address;
  } else {
    cell.name.text = [placemark.areasOfInterest objectAtIndex:0];
  }
}


-(NSString*) formatLocationAddress:(CLPlacemark*)placemark
{
#if 1
  return ABCreateStringWithAddressDictionary(placemark.addressDictionary, YES);
#else
  NSMutableString* addressString = [NSMutableString new];
  
  if (placemark.thoroughfare)     { [addressString appendFormat:@"%@ ", placemark.thoroughfare]; }
  if (placemark.subThoroughfare)  { [addressString appendFormat:@"%@\n", placemark.subThoroughfare]; }
  if (placemark.locality)         { [addressString appendFormat:@"%@ ", placemark.administrativeArea]; }
  if (placemark.postalCode)       { [addressString appendFormat:@"%@ ", placemark.postalCode]; }
  if (placemark.subLocality)      { [addressString appendFormat:@"%@ ", placemark.subLocality]; }
  if (placemark.country)          { [addressString appendFormat:@"%@ ", placemark.country]; }
  
  return addressString;
#endif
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
  if (self.displayMode == displayHistory)
  {
    BOOL wasActive = self.searchDisplayController.isActive;
    [self.searchDisplayController setActive:YES animated:YES];
    self.searchBar.text = [self.searchHistory historyEntryAtIndex:indexPath.row];
    
    if ( ! wasActive) {
      [self.searchBar becomeFirstResponder];
    }
    return;
  }
  
  
  CLPlacemark* placemark  = [self.foundPlacemarks objectAtIndex:indexPath.row];
  [self.delegate addPinAtLocation:placemark.location.coordinate withName:[self formatLocationAddress:placemark]];
  self.tabBarController.selectedViewController = self.delegate;
  [self.delegate centerMapOnLocation:placemark.location.coordinate];
}

@end
