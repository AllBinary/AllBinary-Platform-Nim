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
# package org.allbinary.business.context.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule

type
    ContextConfiguration* = ref object of ContextConfigurationInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        emailServerConfigurationInterface*: EmailServerConfigurationInterface

proc newContextConfiguration*(): ContextConfiguration
proc newContextConfiguration*(hashMap: HashMap): ContextConfiguration
proc initContextConfiguration*(this: ContextConfiguration)
proc initContextConfiguration*(this: ContextConfiguration, hashMap: HashMap)
method getEmailServerConfigurationInterface*(this: ContextConfiguration): EmailServerConfigurationInterface {.discardable.}
method setEmailServerConfigurationInterface*(this: ContextConfiguration, emailServerConfigurationInterface: EmailServerConfigurationInterface)

import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfiguration as EmailServerConfigurationModule
export EmailServerConfigurationModule


# Java field initializers run after the base initializer
proc initFieldsContextConfiguration(this: ContextConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initContextConfiguration*(this: ContextConfiguration) =
        this.initFieldsContextConfiguration()
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration")
        this.setEmailServerConfigurationInterface(EmailServerConfigurationInterface(JObject(newEmailServerConfiguration())))

proc newContextConfiguration*(): ContextConfiguration =
    result = jnewNamed(ContextConfiguration(), "org.allbinary.business.context.configuration.ContextConfiguration")
    initContextConfiguration(result)

proc initContextConfiguration*(this: ContextConfiguration, hashMap: HashMap) =
        this.initFieldsContextConfiguration()
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration(HashMap)")
        this.setEmailServerConfigurationInterface(EmailServerConfigurationInterface(JObject(newEmailServerConfiguration(hashMap))))

proc newContextConfiguration*(hashMap: HashMap): ContextConfiguration =
    result = jnewNamed(ContextConfiguration(), "org.allbinary.business.context.configuration.ContextConfiguration")
    initContextConfiguration(result, hashMap)

method getEmailServerConfigurationInterface*(this: ContextConfiguration): EmailServerConfigurationInterface {.discardable.} =
        return this.emailServerConfigurationInterface

method setEmailServerConfigurationInterface*(this: ContextConfiguration, emailServerConfigurationInterface: EmailServerConfigurationInterface) =
        this.emailServerConfigurationInterface = emailServerConfigurationInterface

