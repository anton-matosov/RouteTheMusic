//
//  CESmallButtonTests.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/28/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CESmallButtonTests.h"
#import "CESmallButton.h"

@implementation CESmallButtonTests

CESmallButton* button;
CGSize enlargedSize = {44, 44};
CGPoint pointInsideDefaultSize = {11, 11};
CGPoint pointOutsideDefaultSize = {25, 25};
CGPoint pointOutsideEnlargedSize = {50, 50};

- (void)setUp
{
  button = [[CESmallButton alloc] initWithFrame:CGRectMake(0, 0, 22, 22)];
}

- (void) testSmallButtonDefaults
{
  STAssertTrue(UIEdgeInsetsEqualToEdgeInsets(button.hitTestEdgeInsets, UIEdgeInsetsZero), @"Default hitTestEdgeInsets should be nil");
}

- (void) testSizeToEdgeInsets
{
  [button setButtonTouchableSize:enlargedSize];
  
  UIEdgeInsets expectedEdgeInsets = [self makeSimetricEdgeInsetsWithEdge:-11];
  UIEdgeInsets unExpectedEdgeInsets = [self makeSimetricEdgeInsetsWithEdge:-1];
  
  STAssertTrue(UIEdgeInsetsEqualToEdgeInsets(button.hitTestEdgeInsets, expectedEdgeInsets), @"hitTestEdgeInsets are not equal to expected");
  
  STAssertFalse(UIEdgeInsetsEqualToEdgeInsets(button.hitTestEdgeInsets, unExpectedEdgeInsets), @"hitTestEdgeInsets are equal to UNexpected, hm....");
}

- (UIEdgeInsets)makeSimetricEdgeInsetsWithEdge:(CGFloat)edge
{
  return UIEdgeInsetsMake(edge, edge, edge, edge);
}

- (void) testPointInsideDefaultSize
{
  STAssertTrue([button pointInside:pointInsideDefaultSize withEvent:nil], @"pointInside test for pointInsideDefaultSize should always succeed");
  
  STAssertFalse([button pointInside:pointOutsideDefaultSize withEvent:nil], @"pointInside test for pointOutsideDefaultSize should always fail");
  STAssertFalse([button pointInside:pointOutsideEnlargedSize withEvent:nil], @"pointInside test for pointOutsideEnlargedSize should always fail");
}

- (void) testPointInsideEnlargedSize
{
  [button setButtonTouchableSize:CGSizeMake(44, 44)];
  
  STAssertTrue([button pointInside:pointInsideDefaultSize withEvent:nil], @"pointInside test for pointOutsideDefaultSize should always succeed");
  
  STAssertFalse([button pointInside:pointOutsideEnlargedSize withEvent:nil], @"pointInside test for pointOutsideEnlargedSize should always fail");
}

@end
