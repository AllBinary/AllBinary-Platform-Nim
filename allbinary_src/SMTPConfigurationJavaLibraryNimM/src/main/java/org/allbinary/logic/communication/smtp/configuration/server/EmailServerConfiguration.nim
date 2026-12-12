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
# package org.allbinary.logic.communication.smtp.configuration.server

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule

type
    EmailServerConfiguration* = ref object of EmailServerConfigurationInterface
        logUtil*: LogUtil
        accountName*: string
        password*: string
        smtpServer*: string

proc newEmailServerConfiguration*(): EmailServerConfiguration
proc newEmailServerConfiguration*(hashMap: HashMap): EmailServerConfiguration
proc newEmailServerConfiguration*(account: string, password: string, server: string): EmailServerConfiguration
proc initEmailServerConfiguration*(this: EmailServerConfiguration)
proc initEmailServerConfiguration*(this: EmailServerConfiguration, hashMap: HashMap)
proc initEmailServerConfiguration*(this: EmailServerConfiguration, account: string, password: string, server: string)
method setSmtpServer*(this: EmailServerConfiguration, value: string)
method getSmtpServer*(this: EmailServerConfiguration): string {.discardable.}
method getAccountName*(this: EmailServerConfiguration): string {.discardable.}
method setAccountName*(this: EmailServerConfiguration, accountName: string)
method getPassword*(this: EmailServerConfiguration): string {.discardable.}
method setPassword*(this: EmailServerConfiguration, password: string)
method log*(this: EmailServerConfiguration)
method toString*(this: EmailServerConfiguration): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData as EmailServerConfigurationDataModule
export EmailServerConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsEmailServerConfiguration(this: EmailServerConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.accountName = ""
    this.password = ""
    this.smtpServer = ""
    discard

proc initEmailServerConfiguration*(this: EmailServerConfiguration) =
        this.initFieldsEmailServerConfiguration()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.setSmtpServer(StringUtil.getInstance().EMPTY_STRING)

proc newEmailServerConfiguration*(): EmailServerConfiguration =
    result = jnewNamed(EmailServerConfiguration(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration")
    initEmailServerConfiguration(result)

proc initEmailServerConfiguration*(this: EmailServerConfiguration, hashMap: HashMap) =
        this.initFieldsEmailServerConfiguration()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, "EmailServerConfiguration(HashMap)")
        this.setAccountName(jCastString(hashMap.get(EmailServerConfigurationData.ACCOUNT)))
        this.setPassword(jCastString(hashMap.get(EmailServerConfigurationData.PASSWORD)))
        this.setSmtpServer(jCastString(hashMap.get(EmailServerConfigurationData.SERVER)))
        this.log()

proc newEmailServerConfiguration*(hashMap: HashMap): EmailServerConfiguration =
    result = jnewNamed(EmailServerConfiguration(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration")
    initEmailServerConfiguration(result, hashMap)

proc initEmailServerConfiguration*(this: EmailServerConfiguration, account: string, password: string, server: string) =
        this.initFieldsEmailServerConfiguration()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, "EmailServerConfiguration(HashMap)")
        this.setAccountName(account)
        this.setPassword(password)
        this.setSmtpServer(server)
        this.log()

proc newEmailServerConfiguration*(account: string, password: string, server: string): EmailServerConfiguration =
    result = jnewNamed(EmailServerConfiguration(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration")
    initEmailServerConfiguration(result, account, password, server)

method setSmtpServer*(this: EmailServerConfiguration, value: string) =
        this.smtpServer = value

method getSmtpServer*(this: EmailServerConfiguration): string {.discardable.} =
        return this.smtpServer

method getAccountName*(this: EmailServerConfiguration): string {.discardable.} =
        return this.accountName

method setAccountName*(this: EmailServerConfiguration, accountName: string) =
        this.accountName = accountName

method getPassword*(this: EmailServerConfiguration): string {.discardable.} =
        return this.password

method setPassword*(this: EmailServerConfiguration, password: string) =
        this.password = password

method log*(this: EmailServerConfiguration) =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.toString(), this, "EmailServerConfiguration")

method toString*(this: EmailServerConfiguration): string {.discardable.} =
        return jstr(jstr(jstr(jstr(jstr(jstr("Email Server Configuration:\n") & jstr("Smtp Server: \n")) & jstr(this.getSmtpServer())) & jstr("\nAccount Name: ")) & jstr(this.getAccountName())) & jstr("\nPassword: ")) & jstr(this.getPassword())

