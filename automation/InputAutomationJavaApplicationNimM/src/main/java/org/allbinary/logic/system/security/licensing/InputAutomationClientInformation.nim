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
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/AbeClientInformation as AbeClientInformationModule
export AbeClientInformationModule

type
    InputAutomationClientInformation* = ref object of AbeClientInformation

proc newInputAutomationClientInformation*(): InputAutomationClientInformation
proc initInputAutomationClientInformation*(this: InputAutomationClientInformation)



proc initInputAutomationClientInformation*(this: InputAutomationClientInformation) =
        initAbeClientInformation(this, "InputAutomationTool", "0.0.1", "InputAutomationTool 0.0.1", "IA")

proc newInputAutomationClientInformation*(): InputAutomationClientInformation =
    result = jnewNamed(InputAutomationClientInformation(), "org.allbinary.logic.system.security.licensing.InputAutomationClientInformation")
    initInputAutomationClientInformation(result)

when declared(newInputAutomationClientInformationHook0):
    newInputAutomationClientInformationHook0 = proc (): AbeClientInformation = newInputAutomationClientInformation()

