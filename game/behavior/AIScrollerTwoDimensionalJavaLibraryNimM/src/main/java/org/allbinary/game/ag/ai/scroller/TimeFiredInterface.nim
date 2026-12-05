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
# package org.allbinary.game.ag.ai.scroller

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TimeFiredInterface* = ref object of JObject

proc newTimeFiredInterface*(): TimeFiredInterface = TimeFiredInterface()



method getLastFireTime*(this: TimeFiredInterface): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastFireTime")

