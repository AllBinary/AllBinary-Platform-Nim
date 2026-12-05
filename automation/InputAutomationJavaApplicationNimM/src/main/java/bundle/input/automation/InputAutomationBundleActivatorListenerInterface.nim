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
# package bundle.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InputAutomationBundleActivatorListenerInterface* = ref object of JObject

proc newInputAutomationBundleActivatorListenerInterface*(): InputAutomationBundleActivatorListenerInterface = InputAutomationBundleActivatorListenerInterface()



method registerAsService*(this: InputAutomationBundleActivatorListenerInterface) {.base.} =
        raise newJException("AbstractMethodError", "registerAsService")

method useServices*(this: InputAutomationBundleActivatorListenerInterface) {.base.} =
        raise newJException("AbstractMethodError", "useServices")

