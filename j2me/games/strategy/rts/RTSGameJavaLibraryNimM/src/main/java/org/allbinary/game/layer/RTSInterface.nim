#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    RTSInterface* = ref object of JObject

proc newRTSInterface*(): RTSInterface = RTSInterface()



method isSelfUpgradeable*(this: RTSInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isSelfUpgradeable")

method isCompleted*(this: RTSInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isCompleted")

method getPercentComplete*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPercentComplete")

method getLevel*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLevel")

method getMaxLevel*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxLevel")

method getCost*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCost")

method downgrade*(this: RTSInterface) {.base.} =
        raise newJException("AbstractMethodError", "downgrade")

method getDowngradeCost*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDowngradeCost")

method isDowngradeable*(this: RTSInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDowngradeable")

method getUpgradeCost*(this: RTSInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUpgradeCost")

method isUpgradeable*(this: RTSInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isUpgradeable")

method upgrade*(this: RTSInterface) {.base.} =
        raise newJException("AbstractMethodError", "upgrade")

