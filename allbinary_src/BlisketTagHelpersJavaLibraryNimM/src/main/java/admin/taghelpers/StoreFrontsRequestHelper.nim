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
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    StoreFrontsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        pageContext*: PageContext
        request*: HttpServletRequest
        weblisketSession*: WeblisketSession
        storeName*: string
        modifyingStoreFrontInterface*: StoreFrontInterface
        portion*: Portion

proc newStoreFrontsRequestHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontsRequestHelper
proc initStoreFrontsRequestHelper*(this: StoreFrontsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: StoreFrontsRequestHelper) {.base.}
method update*(this: StoreFrontsRequestHelper): string {.discardable.}
method sendStoreCreatedEmails*(this: StoreFrontsRequestHelper) {.base.}
method install*(this: StoreFrontsRequestHelper): string {.base, discardable.}
method insert*(this: StoreFrontsRequestHelper): string {.discardable.}
method delete*(this: StoreFrontsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons as AdminUserEmailEventHandlerSingletonsModule
export AdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons as StoreAdminUserEmailEventHandlerSingletonsModule
export StoreAdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/info/AdminEmailInfo as AdminEmailInfoModule
export AdminEmailInfoModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/communication/smtp/info/StoreEmailInfo as StoreEmailInfoModule
export StoreEmailInfoModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontsRequestHelper(this: StoreFrontsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    
    this.storeName = ""
    
    
    discard

proc initStoreFrontsRequestHelper*(this: StoreFrontsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsStoreFrontsRequestHelper()
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.portion = newPortion(hashMap)
        this.getFormData()

proc newStoreFrontsRequestHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontsRequestHelper =
    result = jnewNamed(StoreFrontsRequestHelper(), "admin.taghelpers.StoreFrontsRequestHelper")
    initStoreFrontsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: StoreFrontsRequestHelper) {.base.} =
        this.storeName = this.weblisketSession.getStoreName()
        this.modifyingStoreFrontInterface = StoreFrontInterface(JObject(newStoreFront(this.request)))

method update*(this: StoreFrontsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Updated Successfully"
            var hashMapData: HashMap = this.modifyingStoreFrontInterface.toHashMap()
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().update(hashMapData)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method sendStoreCreatedEmails*(this: StoreFrontsRequestHelper) {.base.} =
        var storeManagerEmailSubject: string = jstr("Store Manager Nofification For Store: ") & jstr(this.modifyingStoreFrontInterface.getName())
        var adminEmailSubject: string = jstr("Admin Notification For Store: ") & jstr(this.modifyingStoreFrontInterface.getName())
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Store Created: ")
        stringBuffer.append(this.modifyingStoreFrontInterface.getName())
        stringBuffer.append("\n\n")
        stringBuffer.append("Click here for the Admin Interface:\n")
        stringBuffer.append(this.modifyingStoreFrontInterface.getCurrentHomeHostName())
        stringBuffer.append("/admin/login.jsp\n\n")
        stringBuffer.append("Goto Your Store:\n")
        stringBuffer.append(this.modifyingStoreFrontInterface.getCurrentHomeHostName())
        stringBuffer.append(this.modifyingStoreFrontInterface.getName())
        stringBuffer.append("/index.jsp")
        stringBuffer.append("\n\n")
        stringBuffer.append("UserName: ")
        stringBuffer.append(this.weblisketSession.getUserName())
        var adminEmailTextBody: string = stringBuffer.toString()
        var adminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(adminEmailSubject, adminEmailTextBody)))
        var storeAdminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(this.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)))
        var storeAdminEmailInfo: EmailInfo = newEmailInfo(storeAdminBasicEmailInfo)
        var adminEmailInfo: EmailInfo = newEmailInfo(adminBasicEmailInfo)
        var adminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.STORECREATED)
        var storeAdminUserEmailEventHandler: UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.STORECREATED, this.abeClientInformation, this.modifyingStoreFrontInterface)
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STORECREATED, storeAdminEmailInfo)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STORECREATED, adminEmailInfo)

method install*(this: StoreFrontsRequestHelper): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Intall StoreFront Successfully: ")
            stringBuffer.appendint(int32(this.portion.getCurrent().intValue()))
            stringBuffer.append(" of ")
            stringBuffer.appendint(int32(this.portion.getTotal().intValue()))
            var success: string = stringBuffer.toString()
            this.modifyingStoreFrontInterface.install(this.portion.getCurrent().intValue(), this.portion.getTotal().intValue())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "install()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to Install storefront"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "install()", e)
            return error

method insert*(this: StoreFrontsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Added Successfully"
            var values: BasicArrayList = this.modifyingStoreFrontInterface.toVector()
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().insert(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add storefront"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: StoreFrontsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Delete Successfully"
            StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().delete(this.storeName)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

when declared(newStoreFrontsRequestHelperHook2):
    newStoreFrontsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newStoreFrontsRequestHelper(hashMap, pageContext)

