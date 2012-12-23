//
//  RTMSearchResultsTableViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/20/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMSearchResultsTableViewController.h"
#import "RTMConfig.h"
#import "Location.h"
#import "RTMGeocodingSearchHistory.h"
#import <CoreLocation/CLPlacemark.h>
#import <AddressBookUI/AddressBookUI.h>

@interface RTMSearchResultsTableViewController ()

#define STR(aString) aString ? aString : @"" 

enum DisplayMode {displayHistory, displaySearchResults};

@property (nonatomic) enum DisplayMode displayMode;
@property (strong, nonatomic) RTMGeocodingSearchHistory* searchHistory;
@property (strong, nonatomic) NSArray* searchResult;
@property (strong, nonatomic) GeocoderManager* geocoder;

@property (weak, nonatomic) UITableView* resultsTableView;

@end

@implementation RTMSearchResultsTableViewController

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
  [self.searchHistory addEntryToHistory:@"aaaa"];
  [self.searchHistory addEntryToHistory:@"ss"];
  [self.searchHistory addEntryToHistory:@"ddd"];
  [self.searchHistory addEntryToHistory:@"ffffff"];
}

- (void)viewDidLoad
{
  [super viewDidLoad];
  
  // Uncomment the following line to preserve selection between presentations.
  // self.clearsSelectionOnViewWillAppear = NO;
  
  // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
  // self.navigationItem.rightBarButtonItem = self.editButtonItem;
}

- (void)didReceiveMemoryWarning
{
  [super didReceiveMemoryWarning];
  // Dispose of any resources that can be recreated.
}

-(NSArray*) searchResult
{
  if (!_searchResult)
  {
    _searchResult = [NSMutableArray new];
  }
  
  return _searchResult;
}


-(GeocoderManager*) geocoder
{
  if ( ! _geocoder)
  {
    _geocoder = [[GeocoderManager alloc] initWithApikey:apiKey searchFor:nil];
    _geocoder.delegate = self;
  }
  return _geocoder;
}

-(RTMGeocodingSearchHistory*) searchHistory
{
  if (!_searchHistory)
  {
    _searchHistory = [RTMGeocodingSearchHistory new];
  }
  
  return _searchHistory;
}

-(void) setResultsTableView:(UITableView*)newValue
{
  if (!_resultsTableView)
  {
    _resultsTableView = newValue;
  }
}

#pragma mark - Search results collection

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
  NSLog(@"Search was started");
  [UIApplication sharedApplication].networkActivityIndicatorVisible = YES;
  [self.geocoder addSearchTask:searchBar.text];
  //searchHelper.hidden = YES;
  [searchBar resignFirstResponder];
  
  [self.searchHistory addEntryToHistory:searchBar.text];
}

-(void) searchIsFinished:(NSArray*) results inBounds:(BBox*) bounds
{
  NSLog(@"Search is finished %@", results);
  
  self.searchResult = results;
  self.displayMode = displaySearchResults;
  [self.resultsTableView reloadData];
  
  [UIApplication sharedApplication].networkActivityIndicatorVisible = NO;
}


- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchString:(NSString *)searchString
{
//  scope = [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:[self.searchDisplayController.searchBar selectedScopeButtonIndex]];
 
  [self.searchHistory filterHistoryByMask:searchString];
  self.displayMode = displayHistory;
  
  // Return YES to cause the search result table view to be reloaded.
  return YES;
}

//- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchScope:(NSInteger)searchOption
//{
////  [self filterContentForSearchText:[self.searchDisplayController.searchBar text] scope:
////   [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:searchOption]];
//  
//  // Return YES to cause the search result table view to be reloaded.
//  return NO;
//}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
  self.resultsTableView = tableView;
  return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
  self.resultsTableView = tableView;
  if (self.displayMode == displayHistory) {
    return [self.searchHistory tableView:tableView numberOfRowsInSection:section];
  }
  return self.searchResult.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  self.resultsTableView = tableView;
  
  if (self.displayMode == displayHistory) {
    return [self.searchHistory tableView:tableView cellForRowAtIndexPath:indexPath];
  }
  
  static NSString *searchResultCellId = @"SearchResultCell";
  RTMSearchResultCell *cell = [self.tableView dequeueReusableCellWithIdentifier:searchResultCellId];
  
  Location* location  = [self.searchResult objectAtIndex:indexPath.row];
  
  cell.name.text = location.strName;
  cell.location.text = [self formatLocationAddress:location];

  return cell;
}



-(NSString*) formatLocationAddress:(Location*)location
{
  CLLocation* clLocation = [[CLLocation alloc] initWithLatitude:location.fLatitude longitude:location.fLongitude];
  CLLocationDistance distance = [self.currentLocation.location distanceFromLocation:clLocation];
  
  return [NSString stringWithFormat:@"%.1f km. %@ %@ %@ %@ %@", distance / 1000,
                        STR(location.houseNumber), STR(location.road), STR(location.postcode),
                                                                         STR(location.city), STR(location.county)];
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
  // Navigation logic may go here. Create and push another view controller.
  /*
   <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
   // ...
   // Pass the selected object to the new view controller.
   [self.navigationController pushViewController:detailViewController animated:YES];
   */
}

@end
