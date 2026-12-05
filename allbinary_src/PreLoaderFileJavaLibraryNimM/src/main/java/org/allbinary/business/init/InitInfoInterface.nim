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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    InitInfoInterface* = ref object of JObject

proc newInitInfoInterface*(): InitInfoInterface = InitInfoInterface()



method isTesting*(this: InitInfoInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isTesting")

method getTesting*(this: InitInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTesting")

method getTestHtmlPath*(this: InitInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHtmlPath")

method getMainPath*(this: InitInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMainPath")

method setTesting*(this: InitInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTesting")

method setTestHtmlPath*(this: InitInfoInterface, value: AbPath) {.base.} =
        raise newJException("AbstractMethodError", "setTestHtmlPath")

method setMainPath*(this: InitInfoInterface, value: AbPath) {.base.} =
        raise newJException("AbstractMethodError", "setMainPath")

method isTestingValid*(this: InitInfoInterface, testing: string): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isTestingValid")

method isTestHtmlPathValid*(this: InitInfoInterface, value: AbPath): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isTestHtmlPathValid")

method isMainPathValid*(this: InitInfoInterface, value: AbPath): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isMainPathValid")

