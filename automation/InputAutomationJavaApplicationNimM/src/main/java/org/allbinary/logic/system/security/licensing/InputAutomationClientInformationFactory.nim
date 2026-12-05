#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/InputAutomationClientInformation as InputAutomationClientInformationModule
export InputAutomationClientInformationModule

type
    InputAutomationClientInformationFactory* = ref object of JObject

proc newInputAutomationClientInformationFactory*(): InputAutomationClientInformationFactory
proc getInstance*(t: typedesc[InputAutomationClientInformationFactory]): InputAutomationClientInformation {.discardable.}


var InputAutomationClientInformationFactory_instanceValue: InputAutomationClientInformation
var InputAutomationClientInformationFactory_instanceSet = false
proc instance*(t: typedesc[InputAutomationClientInformationFactory]): InputAutomationClientInformation =
    if not InputAutomationClientInformationFactory_instanceSet:
        InputAutomationClientInformationFactory_instanceSet = true
        InputAutomationClientInformationFactory_instanceValue = newInputAutomationClientInformation()
    InputAutomationClientInformationFactory_instanceValue


proc initInputAutomationClientInformationFactory*(this: InputAutomationClientInformationFactory) =
    discard

proc newInputAutomationClientInformationFactory*(): InputAutomationClientInformationFactory =
    result = InputAutomationClientInformationFactory()
    initInputAutomationClientInformationFactory(result)

proc getInstance*(t: typedesc[InputAutomationClientInformationFactory]): InputAutomationClientInformation {.discardable.} =
        return InputAutomationClientInformationFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationClientInformationFactory() {.used.} =
        discard InputAutomationClientInformationFactory.getInstance()
        discard InputAutomationClientInformationFactory.instance


