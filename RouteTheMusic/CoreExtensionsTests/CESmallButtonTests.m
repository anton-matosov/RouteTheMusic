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

CGRect defaultSmallSize = {0, 0, 22, 22};
CGSize enlargedSize = {66, 66};
CGFloat defaultInsets = -11;
CGFloat enlargedInsets = -22;

CGPoint pointInsideDefaultSize = {11, 11};
CGPoint pointOutsideDefaultSize = {45, 45};
CGPoint pointOutsideEnlargedSize = {70, 70};

- (void)setUp
{
  button = [[CESmallButton alloc] initWithFrame:defaultSmallSize];
}

- (void) testSmallButtonDefaults
{
  STAssertTrue(UIEdgeInsetsEqualToEdgeInsets(button.hitTestEdgeInsets, [self makeSimetricEdgeInsetsWithEdge:defaultInsets]), @"Default hitTestEdgeInsets should be zero");
}

- (void) testSizeToEdgeInsets
{
  [button setButtonTouchableSize:enlargedSize];
  
  UIEdgeInsets expectedEdgeInsets = [self makeSimetricEdgeInsetsWithEdge:enlargedInsets];
  UIEdgeInsets unExpectedEdgeInsets = [self makeSimetricEdgeInsetsWithEdge:-20];
  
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
