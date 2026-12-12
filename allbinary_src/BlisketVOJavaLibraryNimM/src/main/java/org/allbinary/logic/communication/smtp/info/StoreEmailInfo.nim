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
# package org.allbinary.logic.communication.smtp.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule

type
    StoreEmailInfo* = ref object of BasicEmailInfo
        logUtilOfStoreEmailInfo*: LogUtil
        storeFrontInterface*: StoreFrontInterface

proc newStoreEmailInfo*(storeFrontInterface: StoreFrontInterface, subject: string, textBody: string): StoreEmailInfo
proc initStoreEmailInfo*(this: StoreEmailInfo, storeFrontInterface: StoreFrontInterface, subject: string, textBody: string)
method init*(this: StoreEmailInfo)

import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreEmailInfo(this: StoreEmailInfo) =
    this.logUtilOfStoreEmailInfo = LogUtil.getInstance()
    
    discard

proc initStoreEmailInfo*(this: StoreEmailInfo, storeFrontInterface: StoreFrontInterface, subject: string, textBody: string) =
        initBasicEmailInfo(this, subject, textBody)
        this.initFieldsStoreEmailInfo()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtilOfStoreEmailInfo.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.storeFrontInterface = storeFrontInterface
        this.init()

proc newStoreEmailInfo*(storeFrontInterface: StoreFrontInterface, subject: string, textBody: string): StoreEmailInfo =
    result = jnewNamed(StoreEmailInfo(), "org.allbinary.logic.communication.smtp.info.StoreEmailInfo")
    initStoreEmailInfo(result, storeFrontInterface, subject, textBody)

method init*(this: StoreEmailInfo) =
        var contextConfigurationInterface: ContextConfigurationInterface = this.storeFrontInterface.getContextConfigurationInterface()
        var emailServerConfigurationInterface: EmailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface()
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface)

when declared(newStoreEmailInfoHook3):
    newStoreEmailInfoHook3 = proc (storeFrontInterface: StoreFrontInterface, subject: string, textBody: string): BasicEmailInfo = newStoreEmailInfo(storeFrontInterface, subject, textBody)

