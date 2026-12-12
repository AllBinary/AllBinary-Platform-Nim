#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/j2me/workarea/tools/PointsInterface as PointsInterfaceModule
export PointsInterfaceModule

type
    Points* = ref object of PointsInterface
        pointVector*: BasicArrayList

proc newPoints*(): Points
proc initPoints*(this: Points)
method init*(this: Points) {.base.}
method getPoints*(this: Points): BasicArrayList {.discardable.}
method addPoints*(this: Points, vector: BasicArrayList)
method isValid*(this: Points): bool {.base, discardable.}
method getSize*(this: Points): int32 {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsPoints(this: Points) =
    
    discard

proc initPoints*(this: Points) =
        this.initFieldsPoints()
        this.pointVector = newBasicArrayListD()

proc newPoints*(): Points =
    result = jnewNamed(Points(), "org.allbinary.graphics.j2me.workarea.tools.Points")
    initPoints(result)

method init*(this: Points) {.base.} =
        this.pointVector.clear()

method getPoints*(this: Points): BasicArrayList {.discardable.} =
        return this.pointVector

method addPoints*(this: Points, vector: BasicArrayList) =
        this.pointVector.addAll2(vector)

method isValid*(this: Points): bool {.base, discardable.} =
        if this.pointVector.size() > 1:
            return true
        else:
            return false

method getSize*(this: Points): int32 {.base, discardable.} =
        return this.pointVector.size()

