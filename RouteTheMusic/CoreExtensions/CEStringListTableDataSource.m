//
//  RTMGeocodingSearchHistory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "CEStringListTableDataSource.h"
#import <UIKit/UITableViewCell.h>
#import <UIKit/UILabel.h>

@interface CEStringListTableDataSource ()

@property (strong, nonatomic) NSArray* displayItems;
@property (strong, nonatomic) NSMutableArray* items;
@property (strong, nonatomic) NSMutableArray* filteredItems;
@property (strong, nonatomic) NSString* filterMask;

@end

@implementation CEStringListTableDataSource

static NSString *cellReuseIdentifier = @"CEStringListTableDataSource_Cell";

-(NSArray*) displayItems
{
  if (!_displayItems)
  {
    _displayItems = self.items;
  }
  
  return _displayItems;
}

-(NSMutableArray*) items
{
  if (!_items)
  {
    _items = [NSMutableArray new];
  }
  
  return _items;
}

-(NSMutableArray*) filteredItems
{
  if (!_filteredItems)
  {
    _filteredItems = [NSMutableArray new];
  }
  
  return _filteredItems;
}

-(NSString*) stringAtIndex:(NSInteger) index
{
  return [self.displayItems objectAtIndex:index];
}

-(void) addString:(NSString*) historyEntry
{
  if ([self.items containsObject:historyEntry]) {
    return;
  }
  [self.items addObject:historyEntry];
  [self filterListByMask:self.filterMask];
}

-(void) filterListByMask:(NSString*) filterMask
{
  self.filterMask = filterMask;
  
  if (filterMask.length == 0)
  {
    self.displayItems = self.items.mutableCopy;
    return;
  }
  
  [self.filteredItems removeAllObjects]; // First clear the filtered array.
  
  NSPredicate *predicate = [NSPredicate predicateWithFormat:@"(SELF contains[cd] %@)", filterMask];
  for (NSString* historyEntry in self.items)
  {
    if([predicate evaluateWithObject:historyEntry])
    {
      [self.filteredItems addObject:historyEntry];
    }
  }
  
  self.displayItems = self.filteredItems;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
  return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
  return self.displayItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellReuseIdentifier];
  
  if (!cell) {
    cell = [[UITableViewCell alloc]  initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellReuseIdentifier];
  }
  
  cell.textLabel.text = [self.displayItems objectAtIndex:indexPath.row];
  
  return cell;
}

@end
