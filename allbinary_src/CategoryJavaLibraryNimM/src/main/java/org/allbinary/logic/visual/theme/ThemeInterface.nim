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
# package org.allbinary.logic.visual.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

type
    ThemeInterface* = ref object of TableMappingInterface

proc newThemeInterface*(): ThemeInterface = ThemeInterface()



method getName*(this: ThemeInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getPath*(this: ThemeInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPath")

method getPreviewImageName*(this: ThemeInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPreviewImageName")

method getPreviewImagePath*(this: ThemeInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPreviewImagePath")

