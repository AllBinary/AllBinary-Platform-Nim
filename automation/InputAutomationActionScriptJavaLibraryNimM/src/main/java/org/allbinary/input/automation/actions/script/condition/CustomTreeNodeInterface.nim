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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/actions/script/condition/JPopupMenu as JPopupMenuModule
export JPopupMenuModule

type
    CustomTreeNodeInterface* = ref object of MutableTreeNode

proc newCustomTreeNodeInterface*(): CustomTreeNodeInterface = CustomTreeNodeInterface()



method getJPopupMenu*(this: CustomTreeNodeInterface): JPopupMenu {.discardable.} =
        raise newJException("AbstractMethodError", "getJPopupMenu")

