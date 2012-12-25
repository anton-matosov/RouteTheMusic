//
//  RTMGeocodingSearchHistory.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMGeocodingSearchHistory.h"
#import <UIKit/UITableViewCell.h>
#import <UIKit/UILabel.h>

@interface RTMGeocodingSearchHistory ()

@property (strong, nonatomic) NSMutableArray* historyItems;
@property (strong, nonatomic) NSMutableArray* filteredHistoryItems;
@property (strong, nonatomic) NSString* filterMask;

@end

@implementation RTMGeocodingSearchHistory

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

-(NSString*) objectAtIndex:(NSInteger) index
{
  return [self.filteredHistoryItems objectAtIndex:index];
}

-(void) addEntryToHistory:(NSString*) historyEntry
{
  [self.historyItems addObject:historyEntry];
  [self filterHistoryByMask:self.filterMask];
}

-(void) filterHistoryByMask:(NSString*) filterMask
{
  self.filterMask = filterMask;
  
  if (filterMask.length == 0)
  {
    self.filteredHistoryItems = self.historyItems.mutableCopy;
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
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
  return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
  return self.filteredHistoryItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
  static NSString *searchResultCellId = @"SearchResultCell";
  UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:searchResultCellId];
  
  if (!cell) {
    cell = [[UITableViewCell alloc]  initWithStyle:UITableViewCellStyleDefault reuseIdentifier:searchResultCellId];
  }
  
  cell.textLabel.text = [self.filteredHistoryItems objectAtIndex:indexPath.row];
  
  return cell;
}

@end
