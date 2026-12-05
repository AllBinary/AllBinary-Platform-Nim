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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputInterface as ProfileActionScriptOutputInterfaceModule
export ProfileActionScriptOutputInterfaceModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes as ImageTypesModule
export ImageTypesModule

type
    ImageActionScriptOutputInterface* = ref object of ProfileActionScriptOutputInterface

proc newImageActionScriptOutputInterface*(): ImageActionScriptOutputInterface = ImageActionScriptOutputInterface()



method getImageTypes*(this: ImageActionScriptOutputInterface): ImageTypes {.discardable.} =
        raise newJException("AbstractMethodError", "getImageTypes")

method setImageTypes*(this: ImageActionScriptOutputInterface, imageTypes: ImageTypes) =
        raise newJException("AbstractMethodError", "setImageTypes")

method isSaved*(this: ImageActionScriptOutputInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isSaved")

method setSaved*(this: ImageActionScriptOutputInterface, saved: bool) =
        raise newJException("AbstractMethodError", "setSaved")

method isDisplay*(this: ImageActionScriptOutputInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isDisplay")

method setDisplay*(this: ImageActionScriptOutputInterface, display: bool) =
        raise newJException("AbstractMethodError", "setDisplay")

method log*(this: ImageActionScriptOutputInterface) =
        raise newJException("AbstractMethodError", "log")

