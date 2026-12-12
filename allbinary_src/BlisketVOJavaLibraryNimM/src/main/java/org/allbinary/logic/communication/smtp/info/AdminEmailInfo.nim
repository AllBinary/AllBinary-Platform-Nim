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
    AdminEmailInfo* = ref object of BasicEmailInfo
        logUtilOfAdminEmailInfo*: LogUtil

proc newAdminEmailInfo*(subject: string, textBody: string): AdminEmailInfo
proc initAdminEmailInfo*(this: AdminEmailInfo, subject: string, textBody: string)
method init*(this: AdminEmailInfo)

import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule
import org/allbinary/business/user/modules/admin/configuration/AdminConfiguration as AdminConfigurationModule
export AdminConfigurationModule
import org/allbinary/business/user/modules/admin/configuration/AdminConfigurationInterface as AdminConfigurationInterfaceModule
export AdminConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAdminEmailInfo(this: AdminEmailInfo) =
    this.logUtilOfAdminEmailInfo = LogUtil.getInstance()
    discard

proc initAdminEmailInfo*(this: AdminEmailInfo, subject: string, textBody: string) =
        initBasicEmailInfo(this, subject, textBody)
        this.initFieldsAdminEmailInfo()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtilOfAdminEmailInfo.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.init()

proc newAdminEmailInfo*(subject: string, textBody: string): AdminEmailInfo =
    result = jnewNamed(AdminEmailInfo(), "org.allbinary.logic.communication.smtp.info.AdminEmailInfo")
    initAdminEmailInfo(result, subject, textBody)

method init*(this: AdminEmailInfo) =
        var adminConfigurationInterface: AdminConfigurationInterface = AdminConfigurationInterface(JObject(newAdminConfiguration()))
        var contextConfigurationInterface: ContextConfigurationInterface = adminConfigurationInterface.getContextConfigurationInterface()
        var emailServerConfigurationInterface: EmailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface()
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface)

when declared(newAdminEmailInfoHook2):
    newAdminEmailInfoHook2 = proc (subject: string, textBody: string): BasicEmailInfo = newAdminEmailInfo(subject, textBody)

