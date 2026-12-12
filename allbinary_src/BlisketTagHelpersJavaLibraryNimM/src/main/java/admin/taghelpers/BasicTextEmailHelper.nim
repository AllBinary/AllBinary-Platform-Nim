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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    BasicTextEmailHelper* = ref object of TagHelper
        abeClientInformation*: AbeClientInformationInterface
        hashMap*: HashMap
        pageContext*: PageContext

proc newBasicTextEmailHelper*(hashMap: HashMap, pageContext: PageContext): BasicTextEmailHelper
proc initBasicTextEmailHelper*(this: BasicTextEmailHelper, hashMap: HashMap, pageContext: PageContext)
method send*(this: BasicTextEmailHelper) {.base.}

import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons as AdminUserEmailEventHandlerSingletonsModule
export AdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/info/AdminEmailInfo as AdminEmailInfoModule
export AdminEmailInfoModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasicTextEmailHelper(this: BasicTextEmailHelper) =
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    discard

proc initBasicTextEmailHelper*(this: BasicTextEmailHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsBasicTextEmailHelper()
        this.pageContext = pageContext
        this.hashMap = hashMap

proc newBasicTextEmailHelper*(hashMap: HashMap, pageContext: PageContext): BasicTextEmailHelper =
    result = jnewNamed(BasicTextEmailHelper(), "admin.taghelpers.BasicTextEmailHelper")
    initBasicTextEmailHelper(result, hashMap, pageContext)

method send*(this: BasicTextEmailHelper) {.base.} =
        var adminEmailSubject: string = jCastString(this.hashMap.get("Subject"))
        var adminEmailTextBody: string = jCastString(this.hashMap.get("Body"))
        var adminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(adminEmailSubject, adminEmailTextBody)))
        var adminEmailInfo: EmailInfo = newEmailInfo(adminBasicEmailInfo)
        var adminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.INSTALLER)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.INSTALLER, adminEmailInfo)

when declared(newBasicTextEmailHelperHook2):
    newBasicTextEmailHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newBasicTextEmailHelper(hashMap, pageContext)

