//
//  CESmallButton.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/27/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CESmallButton.h"

@implementation CESmallButton

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event
{
  if( ! self.enabled
     || self.hidden
     || UIEdgeInsetsEqualToEdgeInsets(self.hitTestEdgeInsets, UIEdgeInsetsZero) )
  {
    return [super pointInside:point withEvent:event];
  }
  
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
