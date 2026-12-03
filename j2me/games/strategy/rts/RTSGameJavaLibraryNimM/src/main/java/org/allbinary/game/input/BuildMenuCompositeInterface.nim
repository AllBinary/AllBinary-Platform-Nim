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
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule

type
    BuildMenuCompositeInterface* = ref object of JObject

proc newBuildMenuCompositeInterface*(): BuildMenuCompositeInterface = BuildMenuCompositeInterface()



method getCurrentScrollSelectionForm*(this: BuildMenuCompositeInterface): ScrollSelectionForm {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentScrollSelectionForm")

method setCurrentScrollSelectionForm*(this: BuildMenuCompositeInterface, currentScrollSelectionForm: ScrollSelectionForm) {.base.} =
        raise newJException("AbstractMethodError", "setCurrentScrollSelectionForm")

method getBuildingScrollSelectionForm*(this: BuildMenuCompositeInterface): ScrollSelectionForm {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBuildingScrollSelectionForm")

