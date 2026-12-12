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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/business/installer/InitDb as InitDbModule
export InitDbModule

#Warning you must have sql root access
type
    DynamicInitDb* = ref object of InitDb

proc newDynamicInitDb*(abeClientInformation: AbeClientInformationInterface): DynamicInitDb
proc newDynamicInitDb*(abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): DynamicInitDb
proc initDynamicInitDb*(this: DynamicInitDb, abeClientInformation: AbeClientInformationInterface)
proc initDynamicInitDb*(this: DynamicInitDb, abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface)

import org/allbinary/business/init/db/InitDbHelperFactory as InitDbHelperFactoryModule
export InitDbHelperFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initDynamicInitDb*(this: DynamicInitDb, abeClientInformation: AbeClientInformationInterface) =
        initInitDb(this)
        this.setHelper(InitDbHelperFactory.getInstance(abeClientInformation))

proc newDynamicInitDb*(abeClientInformation: AbeClientInformationInterface): DynamicInitDb =
    result = jnewNamed(DynamicInitDb(), "org.allbinary.business.installer.DynamicInitDb")
    initDynamicInitDb(result, abeClientInformation)

proc initDynamicInitDb*(this: DynamicInitDb, abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface) =
        initInitDb(this)
        this.setHelper(InitDbHelperFactory.getInstance(abeClientInformation, databaseConnectionInfoInterface))

proc newDynamicInitDb*(abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): DynamicInitDb =
    result = jnewNamed(DynamicInitDb(), "org.allbinary.business.installer.DynamicInitDb")
    initDynamicInitDb(result, abeClientInformation, databaseConnectionInfoInterface)

when declared(newDynamicInitDbHook1):
    newDynamicInitDbHook1 = proc (abeClientInformation: AbeClientInformationInterface): InitDb = newDynamicInitDb(abeClientInformation)

when declared(newDynamicInitDbHook2):
    newDynamicInitDbHook2 = proc (abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): InitDb = newDynamicInitDb(abeClientInformation, databaseConnectionInfoInterface)

