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
import org/allbinary/graphics/j2me/workarea/tools/PointsInterface as PointsInterfaceModule
export PointsInterfaceModule

type
    PointsCompositeInterface* = ref object of JObject

proc newPointsCompositeInterface*(): PointsCompositeInterface = PointsCompositeInterface()



method getPointsInterface*(this: PointsCompositeInterface): PointsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPointsInterface")

