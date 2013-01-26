//
//  RTMGeocodingSearchHistory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "CESearchHistoryDataSource.h"
#import <UIKit/UITableViewCell.h>
#import <UIKit/UILabel.h>

@interface CESearchHistoryDataSource ()

@property (strong, nonatomic) NSArray* displayItems;
@property (strong, nonatomic) NSMutableArray* historyItems;
@property (strong, nonatomic) NSMutableArray* filteredHistoryItems;
@property (strong, nonatomic) NSString* filterMask;

@end

@implementation CESearchHistoryDataSource

static NSString *cellReuseIdentifier = @"SearchHistoryDataSource_CellId";

-(NSArray*) displayItems
{
  if (!_displayItems)
  {
    _displayItems = self.historyItems;
  }
  
  return _displayItems;
}

-(NSMutableArray*) historyItems
{
  if (!_historyItems)
  {
    _historyItems = [NSMutableArray new];
  }
  
  return _historyItems;
}

-(NSMutableArray*) filteredHistoryItems
{
  if (!_filteredHistoryItems)
  {
    _filteredHistoryItems = [NSMutableArray new];
  }
  
  return _filteredHistoryItems;
}

-(NSString*) historyEntryAtIndex:(NSInteger) index
{
  return [self.displayItems objectAtIndex:index];
}

-(void) addEntryToHistory:(NSString*) historyEntry
{
  if ([self.historyItems containsObject:historyEntry]) {
    return;
  }
  [self.historyItems addObject:historyEntry];
  [self filterHistoryByMask:self.filterMask];
}

-(void) filterHistoryByMask:(NSString*) filterMask
{
  self.filterMask = filterMask;
  
  if (filterMask.length == 0)
  {
    self.displayItems = self.historyItems.mutableCopy;
    return;
  }
  
  [self.filteredHistoryItems removeAllObjects]; // First clear the filtered array.
  
  NSPredicate *predicate = [NSPredicate predicateWithFormat:@"(SELF contains[cd] %@)", filterMask];
  for (NSString* historyEntry in self.historyItems)
  {
    if([predicate evaluateWithObject:historyEntry])
    {
      [self.filteredHistoryItems addObject:historyEntry];
    }
  }
  
  self.displayItems = self.filteredHistoryItems;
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
