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
# package org.allbinary.input.automation.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    ProfileActionScriptNodeInterface* = ref object of DomNodeInterface

converter jAsMutableTreeNode*(value: ProfileActionScriptNodeInterface): MutableTreeNode = cast[MutableTreeNode](value)
proc newProfileActionScriptNodeInterface*(): ProfileActionScriptNodeInterface = ProfileActionScriptNodeInterface()



method addCondition*(this: ProfileActionScriptNodeInterface, profileActionConditionInterface: ProfileActionScriptNodeInterface) {.base.} =
        raise newJException("AbstractMethodError", "addCondition")

method removeCondition*(this: ProfileActionScriptNodeInterface, profileActionConditionInterface: ProfileActionScriptNodeInterface) {.base.} =
        raise newJException("AbstractMethodError", "removeCondition")

