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
# package org.allbinary.input.automation.actions.script.condition.processors

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface as ProfileActionScriptItemInterfaceModule
export ProfileActionScriptItemInterfaceModule
import org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface as CustomTreeNodeInterfaceModule
export CustomTreeNodeInterfaceModule

type
    ProfileActionScriptProcessorInterface* = ref object of CustomTreeNodeInterface

converter jAsDomNodeInterface*(value: ProfileActionScriptProcessorInterface): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: ProfileActionScriptProcessorInterface): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newProfileActionScriptProcessorInterface*(): ProfileActionScriptProcessorInterface = ProfileActionScriptProcessorInterface()



