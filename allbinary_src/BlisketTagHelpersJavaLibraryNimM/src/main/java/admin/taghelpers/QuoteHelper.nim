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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/business/user/quoterequest/QuoteRequest as QuoteRequestModule
export QuoteRequestModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    QuoteHelper* = ref object of BasicTable
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        portion*: Portion

proc newQuoteHelper*(hashMap: HashMap, pageContext: PageContext): QuoteHelper
proc initQuoteHelper*(this: QuoteHelper, hashMap: HashMap, pageContext: PageContext)
method emailUser*(this: QuoteHelper, quoteRequest: QuoteRequest) {.base.}
method emailAdmins*(this: QuoteHelper, quoteRequest: QuoteRequest) {.base.}
method email*(this: QuoteHelper): string {.base, discardable.}
method drop*(this: QuoteHelper): string {.discardable.}
method create*(this: QuoteHelper): string {.discardable.}
method restore*(this: QuoteHelper): string {.discardable.}
method backup*(this: QuoteHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntity as QuoteRequestEntityModule
export QuoteRequestEntityModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory as QuoteRequestEntityFactoryModule
export QuoteRequestEntityFactoryModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons as AdminUserEmailEventHandlerSingletonsModule
export AdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons as StoreAdminUserEmailEventHandlerSingletonsModule
export StoreAdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons as UserEmailEventHandlerSingletonsModule
export UserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/communication/smtp/info/StoreEmailInfo as StoreEmailInfoModule
export StoreEmailInfoModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsQuoteHelper(this: QuoteHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    
    discard

proc initQuoteHelper*(this: QuoteHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsQuoteHelper()
        var storeName: string = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
            discard
        else:
            this.storeFrontInterface = newStoreFront()
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.portion = newPortion(hashMap)

proc newQuoteHelper*(hashMap: HashMap, pageContext: PageContext): QuoteHelper =
    result = jnewNamed(QuoteHelper(), "admin.taghelpers.QuoteHelper")
    initQuoteHelper(result, hashMap, pageContext)

method emailUser*(this: QuoteHelper, quoteRequest: QuoteRequest) {.base.} =
        var user: UserInterface = UserEntityFactory.getInstance().getUser(quoteRequest.getUserName())
        var userEmailSubject: string = "Quote Request Receipt"
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("This is just a verification email. ")
        stringBuffer.append("We usually respond to quote request within 24 hours.")
        stringBuffer.append("\n\nThank You For Your Business.")
        var userEmailTextBody: string = stringBuffer.toString()
        var basicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(this.storeFrontInterface, userEmailSubject, userEmailTextBody)))
        var emailInfo: EmailInfo = newEmailInfo(basicEmailInfo)
        var userEmailEventHandler: UserEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST, user)
        userEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)

method emailAdmins*(this: QuoteHelper, quoteRequest: QuoteRequest) {.base.} =
        var adminEmailSubject: string = "Quote Request"
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("\nUserName: ")
        stringBuffer.append(quoteRequest.getUserName())
        stringBuffer.append("\nProject Info: \n")
        stringBuffer.append(quoteRequest.getProjectInfo())
        stringBuffer.append("\nUser Comments: \n")
        stringBuffer.append(quoteRequest.getUserComments())
        stringBuffer.append("\nBudget: \n")
        stringBuffer.append(quoteRequest.getBudget())
        stringBuffer.append("\nTime Frame: \n")
        stringBuffer.append(quoteRequest.getTimeFrame())
        stringBuffer.append("\nComments: \n")
        stringBuffer.append(quoteRequest.getComments())
        var adminEmailTextBody: string = stringBuffer.toString()
        var basicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)))
        var emailInfo: EmailInfo = newEmailInfo(basicEmailInfo)
        var storeAdminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST)
        var adminUserEmailEventHandler: UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.QUOTEREQUEST, this.abeClientInformation, this.storeFrontInterface)
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)

method email*(this: QuoteHelper): string {.base, discardable.} =
        try:
            let quoteRequestEntity: QuoteRequestEntity = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance()
            let userName: string = this.weblisketSession.getUserName()
            let vector: BasicArrayList = quoteRequestEntity.getIds(userName)
            var id: int32 = 0
            let size: int32 = vector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var nextId: int32 = (jUnboxInteger(vector.get(index))).intValue()
                    if id < nextId:
                        id = nextId
            var quoteRequest: QuoteRequest = quoteRequestEntity.get(userName, id)
            if (not jIsNil(quoteRequest)):
                this.emailUser(quoteRequest)
                this.emailAdmins(quoteRequest)
                return "Thank You For Your Business.<p/>"
            else:
                raise newJException("Exception", "No Quote Request")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.FAILURE, this, "email", e)
            return "Thank You For Your Business.<p>"

method drop*(this: QuoteHelper): string {.discardable.} =
        try:
            var success: string = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop QuoteRequest table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: QuoteHelper): string {.discardable.} =
        try:
            var success: string = QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create new QuoteRequest table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: QuoteHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: QuoteHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newQuoteHelperHook2):
    newQuoteHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newQuoteHelper(hashMap, pageContext)

