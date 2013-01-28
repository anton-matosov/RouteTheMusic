//
//  CoreExtensionsTests.m
//  CoreExtensionsTests
//
//  Created by Anton Matosov on 1/9/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CoreExtensionsTests.h"
#import "CEOperators.h"
#include "CECompareMacro.h"

@implementation CoreExtensionsTests
{
  CLLocationCoordinate2D coordinates;
  CLLocationCoordinate2D anotherCoordinate;
}

- (void)setUp
{
  [super setUp];
  coordinates.latitude = rand();
  coordinates.longitude = rand();
  anotherCoordinate.latitude = rand();
  anotherCoordinate.longitude = rand();
}

- (void)tearDown
{
  // Tear-down code here.
  
  [super tearDown];
}

- (void)testEqualCoordinatesMacro
{ 
  STAssertTrue(COORD_EQUAL(coordinates.latitude, coordinates.latitude), @"Test COORD_EQUAL positive");
  STAssertFalse(COORD_EQUAL(coordinates.latitude, coordinates.longitude), @"Test COORD_EQUAL negative");
}

- (void)testEqualCoordinatesOperator
{
  STAssertTrue(coordinates == coordinates, @"Test equal coordinates");
  STAssertFalse(coordinates == anotherCoordinate, @"Test non equal coordinates");
  STAssertFalse(anotherCoordinate == coordinates, @"Test non equal coordinates (swapped)");
}

@end
