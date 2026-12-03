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
# package org.allbinary.canvas

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FullScreenInterface* = ref object of JObject

proc newFullScreenInterface*(): FullScreenInterface = FullScreenInterface()



method isFullScreenMode*(this: FullScreenInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isFullScreenMode")

method setFullScreenMode*(this: FullScreenInterface, mode: bool) {.base.} =
        raise newJException("AbstractMethodError", "setFullScreenMode")

method stopWaiting*(this: FullScreenInterface) {.base.} =
        raise newJException("AbstractMethodError", "stopWaiting")

method waitOnNotify*(this: FullScreenInterface, wait: int32) {.base.} =
        raise newJException("AbstractMethodError", "waitOnNotify")

