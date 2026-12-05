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
# package org.allbinary.logic.control.contraints.display.browser

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DisplayInBrowserContraintsInterface* = ref object of JObject

proc newDisplayInBrowserContraintsInterface*(): DisplayInBrowserContraintsInterface = DisplayInBrowserContraintsInterface()



method isMountable*(this: DisplayInBrowserContraintsInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isMountable")

method isFrameable*(this: DisplayInBrowserContraintsInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isFrameable")

method isQuickFrameable*(this: DisplayInBrowserContraintsInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isQuickFrameable")

method setMountable*(this: DisplayInBrowserContraintsInterface, canBeMounted: bool) {.base.} =
        raise newJException("AbstractMethodError", "setMountable")

method setFrameable*(this: DisplayInBrowserContraintsInterface, canBeFramed: bool) {.base.} =
        raise newJException("AbstractMethodError", "setFrameable")

method setQuickFrameable*(this: DisplayInBrowserContraintsInterface, canBeQuickFramed: bool) {.base.} =
        raise newJException("AbstractMethodError", "setQuickFrameable")

method setMountedLink*(this: DisplayInBrowserContraintsInterface, mountedLink: string) {.base.} =
        raise newJException("AbstractMethodError", "setMountedLink")

method getMountedLink*(this: DisplayInBrowserContraintsInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMountedLink")

