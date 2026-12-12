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
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule

type
    EmailInfo* = ref object of JObject
        logUtil*: LogUtil
        basicEmailInfo*: BasicEmailInfo
        htmlAttachment*: string
        contentBase*: string

proc newEmailInfo*(basicEmailInfo: BasicEmailInfo): EmailInfo
proc newEmailInfo*(basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string): EmailInfo
proc initEmailInfo*(this: EmailInfo, basicEmailInfo: BasicEmailInfo)
proc initEmailInfo*(this: EmailInfo, basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string)
method init*(this: EmailInfo, basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string) {.base.}
method getBasicEmailInfo*(this: EmailInfo): BasicEmailInfo {.base, discardable.}
method getHtmlAttachment*(this: EmailInfo): string {.base, discardable.}
method getContentBase*(this: EmailInfo): string {.base, discardable.}
method toString*(this: EmailInfo): string {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEmailInfo(this: EmailInfo) =
    this.logUtil = LogUtil.getInstance()
    
    this.htmlAttachment = ""
    this.contentBase = ""
    discard

proc initEmailInfo*(this: EmailInfo, basicEmailInfo: BasicEmailInfo) =
        this.initFieldsEmailInfo()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.init(basicEmailInfo, nil, nil)

proc newEmailInfo*(basicEmailInfo: BasicEmailInfo): EmailInfo =
    result = jnewNamed(EmailInfo(), "org.allbinary.logic.communication.smtp.info.EmailInfo")
    initEmailInfo(result, basicEmailInfo)

proc initEmailInfo*(this: EmailInfo, basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string) =
        this.initFieldsEmailInfo()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.init(basicEmailInfo, nil, nil)

proc newEmailInfo*(basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string): EmailInfo =
    result = jnewNamed(EmailInfo(), "org.allbinary.logic.communication.smtp.info.EmailInfo")
    initEmailInfo(result, basicEmailInfo, htmlAttachment, contentBase)

method init*(this: EmailInfo, basicEmailInfo: BasicEmailInfo, htmlAttachment: string, contentBase: string) {.base.} =
        this.basicEmailInfo = basicEmailInfo
        this.htmlAttachment = htmlAttachment
        this.contentBase = contentBase

method getBasicEmailInfo*(this: EmailInfo): BasicEmailInfo {.base, discardable.} =
        return this.basicEmailInfo

method getHtmlAttachment*(this: EmailInfo): string {.base, discardable.} =
        return this.htmlAttachment

method getContentBase*(this: EmailInfo): string {.base, discardable.} =
        return this.contentBase

method toString*(this: EmailInfo): string {.discardable.} =
        return jstr("Email Info: \n ") & jstr(this.getBasicEmailInfo().toString())

