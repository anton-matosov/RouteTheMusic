//
//  CESmallButton.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/27/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CESmallButton.h"

@implementation CESmallButton

const CGFloat appleRecomendedButtonSize = 44.f;

- (void)awakeFromNib
{
  [super awakeFromNib];
  [self autoInitEdgeInsets];
}

- (id)initWithFrame:(CGRect)frame
{
  self = [super initWithFrame:frame];
  if (self)
  {
    [self autoInitEdgeInsets];
  }
  return self;
}

- (void)autoInitEdgeInsets
{
  [self setButtonTouchableSize:CGSizeMake(appleRecomendedButtonSize, appleRecomendedButtonSize)];
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event
{
  CGRect relativeFrame = self.bounds;
  CGRect hitFrame = UIEdgeInsetsInsetRect(relativeFrame, self.hitTestEdgeInsets);
  
  return CGRectContainsPoint(hitFrame, point);
}

- (void) setButtonTouchableSize:(CGSize)size
{
  CGRect bounds = self.bounds;
  CGFloat widthDelta = (size.width - bounds.size.width) / 2.f;
  CGFloat heightDelta = (size.height - bounds.size.height) / 2.f;

  widthDelta = MAX(widthDelta, 0.f);
  heightDelta = MAX(heightDelta, 0.f);
  
  self.hitTestEdgeInsets = UIEdgeInsetsMake(-heightDelta, -widthDelta, -heightDelta, -widthDelta);
}

@end
