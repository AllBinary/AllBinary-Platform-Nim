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
# package org.allbinary.business.init.db

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule

type
    InitDbHelperFactory* = ref object of JObject

proc newInitDbHelperFactory*(): InitDbHelperFactory
proc initInitDbHelperFactory*(this: InitDbHelperFactory)
proc getInstance*(t: typedesc[InitDbHelperFactory], abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): JObject {.discardable.}
proc getInstance*(t: typedesc[InitDbHelperFactory], abeClientInformation: AbeClientInformationInterface): JObject {.discardable.}

var InitDbHelperFactory_CLASSNAMEValue: string
var InitDbHelperFactory_CLASSNAMESet = false
var InitDbHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[InitDbHelperFactory]): string =
    if not InitDbHelperFactory_CLASSNAMESet:
        InitDbHelperFactory_CLASSNAMESet = true
        try:
            InitDbHelperFactory_CLASSNAMEValue = "org.allbinary.business.installer.InitDbCrypted"
        except JException:
            InitDbHelperFactory_CLASSNAMEFailed = true
            raise
    elif InitDbHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitDbHelperFactory")
    InitDbHelperFactory_CLASSNAMEValue

import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initInitDbHelperFactory*(this: InitDbHelperFactory) =
        discard
        discard

proc newInitDbHelperFactory*(): InitDbHelperFactory =
    result = jnewNamed(InitDbHelperFactory(), "org.allbinary.business.init.db.InitDbHelperFactory")
    initInitDbHelperFactory(result)

proc getInstance*(t: typedesc[InitDbHelperFactory], abeClientInformation: AbeClientInformationInterface, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): JObject {.discardable.} =
        var params: JArray[JObject] = newJArray[JObject](1, default(JObject))
        var classes: JArray[string] = newJArray[system.string](1, "")
        classes[0] = "DatabaseConnectionInfoInterface"
        params[0] = JObject(JObject(databaseConnectionInfoInterface))
        var anyType: JObject = AbeFactory.getInstance().getInstance(abeClientInformation, InitDbHelperFactory.CLASSNAME, classes, params)
        return anyType

proc getInstance*(t: typedesc[InitDbHelperFactory], abeClientInformation: AbeClientInformationInterface): JObject {.discardable.} =
        var anyType: JObject = AbeFactory.getInstance().getInstance(abeClientInformation, InitDbHelperFactory.CLASSNAME, nil, nil)
        return anyType

when defined(jStaticCheck):
    proc jStaticCheckInitDbHelperFactory() {.used.} =
        discard InitDbHelperFactory.getInstance(default(AbeClientInformationInterface), default(DatabaseConnectionInfoInterface))
        discard InitDbHelperFactory.getInstance(default(AbeClientInformationInterface))


