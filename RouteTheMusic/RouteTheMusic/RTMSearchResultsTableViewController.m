//
//  RTMSearchResultsTableViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/20/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMSearchResultsTableViewController.h"
#import <CoreLocation/CLGeocoder.h>
#import <CoreLocation/CLPlacemark.h>
#import <AddressBookUI/AddressBookUI.h>

@interface RTMSearchResultsTableViewController ()

@property (strong, nonatomic) NSArray* searchResult;
@property (strong, nonatomic) CLGeocoder* geocoder;

@end

@implementation RTMSearchResultsTableViewController

- (id)initWithStyle:(UITableViewStyle)style
{
  self = [super initWithStyle:style];
  if (self) {
    // Custom initialization
  }
  return self;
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

-(CLGeocoder*) geocoder
{
    if (!_geocoder)
    {
        _geocoder = [CLGeocoder new];
    }
    
    return _geocoder;
}

#pragma mark - Search results collection

- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchString:(NSString *)searchString
{
//  [self filterContentForSearchText:searchString scope:
//   [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:[self.searchDisplayController.searchBar selectedScopeButtonIndex]]];
  
  //[self.searchResult addObject:controller.searchBar.text];
  
  [self.geocoder cancelGeocode];
  [self.geocoder geocodeAddressString:controller.searchBar.text
                    completionHandler:^(NSArray *placemarks, NSError *error)
   {
     NSLog(@"geocodeAddressString:completionHandler: Completion Handler called!");
     if (error)
     {
       self.searchResult = nil;
       [controller.searchResultsTableView reloadData];
       
       NSLog(@"Geocode failed with error: %@", error);
       //[self displayError:error];
       return;
     }
     
     //NSLog(@"Received placemarks: %@", placemarks);
     self.searchResult = placemarks;

     //[self displayPlacemarks:placemarks];
     [controller.searchResultsTableView reloadData];
   }];
  
  // Return YES to cause the search result table view to be reloaded.
  return NO;
}


- (BOOL)searchDisplayController:(UISearchDisplayController *)controller shouldReloadTableForSearchScope:(NSInteger)searchOption
{
//  [self filterContentForSearchText:[self.searchDisplayController.searchBar text] scope:
//   [[self.searchDisplayController.searchBar scopeButtonTitles] objectAtIndex:searchOption]];
  
  // Return YES to cause the search result table view to be reloaded.
  return NO;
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

-(id)loadFromNib:(NSString*)name {
	NSArray *objectsInNib = [[NSBundle mainBundle] loadNibNamed:name
                                                        owner:self
                                                      options:nil];
	assert( objectsInNib.count == 1 );
	return [objectsInNib objectAtIndex:0];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  static NSString *CellIdentifier = @"SearchResultCell";
  RTMSearchResultCell *cell = [self.tableView dequeueReusableCellWithIdentifier:CellIdentifier];
  
  CLPlacemark* placemark = [self.searchResult objectAtIndex:indexPath.row];
  
  NSMutableDictionary* address = placemark.addressDictionary.mutableCopy;
  NSLog(@"address: %@", address);
  
  [address setValue:nil forKey:@"Country"]; //remove country as ABCreateStringWithAddressDictionary ignores addCountryName parameter and still includes the country name
  cell.name.text = ABCreateStringWithAddressDictionary(address, NO);
  
  CLLocationDistance distance = [placemark.location distanceFromLocation:self.currentLocation.location];
  
  //http://maps.google.com/maps/geo?q=kharkov
  cell.location.text = [NSString stringWithFormat:@"%.1f km. %@", distance / 1000, placemark.country];
  //cell.distance.text = [NSString stringWithFormat:@"%.1f km", distance / 1000];
  
  return cell;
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
