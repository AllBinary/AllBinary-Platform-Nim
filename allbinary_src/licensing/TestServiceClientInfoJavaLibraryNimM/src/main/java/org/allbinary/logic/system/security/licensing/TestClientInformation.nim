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
    TestClientInformation* = ref object of AbeClientInformation

proc newTestClientInformation*(): TestClientInformation
proc initTestClientInformation*(this: TestClientInformation)



proc initTestClientInformation*(this: TestClientInformation) =
        initAbeClientInformation(this, "Test App Name", "0.0.1", "Test App Name 0.0.1", "TA")

proc newTestClientInformation*(): TestClientInformation =
    result = jnewNamed(TestClientInformation(), "org.allbinary.logic.system.security.licensing.TestClientInformation")
    initTestClientInformation(result)

when declared(newTestClientInformationHook0):
    newTestClientInformationHook0 = proc (): AbeClientInformation = newTestClientInformation()

