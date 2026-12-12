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
# package org.allbinary.bundle.logic.system.loader

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/Bundle as BundleModule
export BundleModule
import org/osgi/framework/ServiceFactory as ServiceFactoryModule
export ServiceFactoryModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/bundle/logic/system/loader/CryptService as CryptServiceModule
export CryptServiceModule

type
    CryptServiceFactory* = ref object of ServiceFactory
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        cryptService*: CryptService

proc newCryptServiceFactory*(): CryptServiceFactory
proc initCryptServiceFactory*(this: CryptServiceFactory)
method getService*(this: CryptServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.}
method ungetService*(this: CryptServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.}



# Java field initializers run after the base initializer
proc initFieldsCryptServiceFactory(this: CryptServiceFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.cryptService = newCryptService()
    discard

proc initCryptServiceFactory*(this: CryptServiceFactory) =
        this.initFieldsCryptServiceFactory()
        discard

proc newCryptServiceFactory*(): CryptServiceFactory =
    result = jnewNamed(CryptServiceFactory(), "org.allbinary.bundle.logic.system.loader.CryptServiceFactory")
    initCryptServiceFactory(result)

method getService*(this: CryptServiceFactory, bundle: Bundle, registration: ServiceRegistration): JObject {.base, discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getService")
        return this.cryptService

method ungetService*(this: CryptServiceFactory, bundle: Bundle, registration: ServiceRegistration, service: JObject) {.base.} =
        discard

