//
//  RTMAutoHideController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/19/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMAutoHideController.h"
#import "RTMConfig.h"

@interface RTMAutoHideController ()
{
  int yPosOut;
  int yPosIn;
  bool isVisible;
}
@property (strong, nonatomic) NSTimer *autohideTimer;

@end

@implementation RTMAutoHideController

-(void) setAnimatedView:(UIView*) view
{
  _animatedView = view;
  if (view)
  {
    yPosIn = view.frame.origin.y;
    yPosOut = view.frame.origin.y - view.frame.size.height;
    
    UITapGestureRecognizer* tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTap:)];
    [tapGesture setNumberOfTouchesRequired:1];
    //[view.superview addGestureRecognizer:tapGesture];
  }
  
  //[self resetAutohideTimerWithDuration:uiAutohideDelayAtStartup];
}

-(void) invalidateAutohideTimer
{
  [self.autohideTimer invalidate]; // if there was an active timer counting down, this stops it
  self.autohideTimer = nil;
}

-(void) resetAutohideTimer
{
  [self resetAutohideTimerWithDuration:uiAutohideDelay];
}

-(void) resetAutohideTimerWithDuration:(double)duration
{
  [self invalidateAutohideTimer];
  self.autohideTimer = [NSTimer scheduledTimerWithTimeInterval:duration
                                                    target:self
                                                  selector:@selector(hideUI)
                                                  userInfo:nil
                                                   repeats:NO];
}

-(void)dealloc
{
  [self invalidateAutohideTimer]; // clean him up
}

-(void)hideUI
{
  if (self.animatedView.isFirstResponder)
  {
    return;
  }
  
  CGRect hiddenPosition = self.animatedView.frame;
  hiddenPosition.origin.y = yPosOut; 

  [UIView animateWithDuration:uiAutohideAnimationDuration
                        delay:0.0
                      options:UIViewAnimationCurveEaseOut
                   animations:^{
                     self.animatedView.frame = hiddenPosition;
                   }
                   completion:^(BOOL finished){
                     if (finished) {
                       isVisible = NO;
                     }
                   }
   ];
}
   
-(void)showUI
{
  CGRect shownPosition = self.animatedView.frame;
  shownPosition.origin.y = yPosIn;

  [UIView animateWithDuration:uiAutohideAnimationDuration
                        delay:0.0
                      options:UIViewAnimationCurveEaseIn
                   animations:^{
                     self.animatedView.frame = shownPosition;
                   }
                   completion:^(BOOL finished){
                     isVisible = finished;
                   }
   ];
}

//- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event
- (void)handleTap:(UITapGestureRecognizer *)sender
{
  if (sender.state == UIGestureRecognizerStateEnded)
  {
    NSLog(@"Touches Ended");
    
    if (self.animatedView.isFirstResponder)
    {
      [self.animatedView resignFirstResponder];
    }
    
    if (isVisible)
    {
      [self invalidateAutohideTimer]; // override waiting associated with auto-hiding
      [self hideUI]; // and hide the UI immediately
    }
    else
    {
      // show UI
      [self showUI]; // animate in the UI and...
      [self resetAutohideTimer]; // set a new timer for auto-hiding.
    }
    
  }
}



@end
