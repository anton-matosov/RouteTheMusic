//
//  CoreExtensionsOperators.cpp
//
//  Created by Anton Matosov on 1/18/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#include "CEOperators.h"
#include <math.h>
#include "CECompareMacro.h"

bool operator==(const CLLocationCoordinate2D& lhs, const CLLocationCoordinate2D& rhs)
{
  bool areEqual = COORD_EQUAL(lhs.latitude, rhs.latitude) && COORD_EQUAL(lhs.longitude, rhs.longitude);
  
  //NSLog(@"%0.10g == %0.10g,  %0.10g == %0.10g, equal: %d", lhs.latitude, rhs.latitude, lhs.longitude, rhs.longitude, areEqual);
  
  return areEqual;
}