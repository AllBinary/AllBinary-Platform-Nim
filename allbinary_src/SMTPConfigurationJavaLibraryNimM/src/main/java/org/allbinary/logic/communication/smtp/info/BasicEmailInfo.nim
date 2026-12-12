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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule

type
    BasicEmailInfo* = ref object of JObject
        logUtil*: LogUtil
        subject*: string
        textBody*: string
        emailServerConfigurationInterface*: EmailServerConfigurationInterface

proc newBasicEmailInfo*(subject: string, textBody: string): BasicEmailInfo
proc initBasicEmailInfo*(this: BasicEmailInfo, subject: string, textBody: string)
method getSubject*(this: BasicEmailInfo): string {.base, discardable.}
method getTextBody*(this: BasicEmailInfo): string {.base, discardable.}
method getEmailServerConfigurationInterface*(this: BasicEmailInfo): EmailServerConfigurationInterface {.base, discardable.}
method setEmailServerConfigurationInterface*(this: BasicEmailInfo, emailServerConfigurationInterface: EmailServerConfigurationInterface) {.base.}
method toString*(this: BasicEmailInfo): string {.discardable.}
method init*(this: BasicEmailInfo) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicEmailInfo(this: BasicEmailInfo) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initBasicEmailInfo*(this: BasicEmailInfo, subject: string, textBody: string) =
        this.initFieldsBasicEmailInfo()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.subject = subject
        this.textBody = textBody

proc newBasicEmailInfo*(subject: string, textBody: string): BasicEmailInfo =
    result = jnewNamed(BasicEmailInfo(), "org.allbinary.logic.communication.smtp.info.BasicEmailInfo")
    initBasicEmailInfo(result, subject, textBody)

method getSubject*(this: BasicEmailInfo): string {.base, discardable.} =
        return this.subject

method getTextBody*(this: BasicEmailInfo): string {.base, discardable.} =
        return this.textBody

method getEmailServerConfigurationInterface*(this: BasicEmailInfo): EmailServerConfigurationInterface {.base, discardable.} =
        return this.emailServerConfigurationInterface

method setEmailServerConfigurationInterface*(this: BasicEmailInfo, emailServerConfigurationInterface: EmailServerConfigurationInterface) {.base.} =
        this.emailServerConfigurationInterface = emailServerConfigurationInterface

method toString*(this: BasicEmailInfo): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.getEmailServerConfigurationInterface().toString())
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append("Subject: \n")
        stringBuffer.append(this.getSubject())
        stringBuffer.append("\nText Body: \n")
        stringBuffer.append(this.getTextBody())
        return stringBuffer.toString()

method init*(this: BasicEmailInfo) {.base.} =
        raise newJException("RuntimeException", "")

