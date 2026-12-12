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
import org/allbinary/business/context/AbContext as AbContextModule
export AbContextModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/TagHelperInterface as TagHelperInterfaceModule
export TagHelperInterfaceModule

type
    StaticPagesRequestHelper* = ref object of AbContext
        logUtilOfStaticPagesRequestHelper*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        request*: HttpServletRequest
        storeName*: string
        searchParams*: SearchParams
        xslFile*: string

converter jAsTagHelperInterface*(value: StaticPagesRequestHelper): TagHelperInterface = cast[TagHelperInterface](value)
proc newStaticPagesRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): StaticPagesRequestHelper
proc initStaticPagesRequestHelper*(this: StaticPagesRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method getFormData*(this: StaticPagesRequestHelper) {.base.}
method email*(this: StaticPagesRequestHelper) {.base.}
method generateStaticPages*(this: StaticPagesRequestHelper): string {.base, discardable.}
method makePublic*(this: StaticPagesRequestHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/AcceptableResponseGenerator as AcceptableResponseGeneratorModule
export AcceptableResponseGeneratorModule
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
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import views/admin/inventory/listings/ProductListingFactory as ProductListingFactoryModule
export ProductListingFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStaticPagesRequestHelper(this: StaticPagesRequestHelper) =
    this.logUtilOfStaticPagesRequestHelper = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    this.storeName = ""
    
    
    discard

proc initStaticPagesRequestHelper*(this: StaticPagesRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initAbContext(this, propertiesHashMap, pageContext)
        this.initFieldsStaticPagesRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.xslFile = jCastString(propertiesHashMap.get(TransformInfoData.getInstance().TEMPLATEFILENAME))
        this.getFormData()

proc newStaticPagesRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): StaticPagesRequestHelper =
    result = jnewNamed(StaticPagesRequestHelper(), "admin.taghelpers.StaticPagesRequestHelper")
    initStaticPagesRequestHelper(result, propertiesHashMap, pageContext)

method getFormData*(this: StaticPagesRequestHelper) {.base.} =
        this.storeName = this.request.getParameter(StoreFrontData.getInstance().NAME)
        this.searchParams = newSearchParams(this.request)

method email*(this: StaticPagesRequestHelper) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtilOfStaticPagesRequestHelper.putF("Generated Static Pages Notification Email", this, "email")
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.storeName)
            var adminEmailSubject: string = "Generated Static Pages Email Notification"
            var adminEmailTextBody: string = jstr("Generated static pages for store: ") & jstr(this.storeName)
            var adminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(adminEmailSubject, adminEmailTextBody)))
            var storeAdminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(storeFrontInterface, adminEmailSubject, adminEmailTextBody)))
            var storeAdminEmailInfo: EmailInfo = newEmailInfo(storeAdminBasicEmailInfo)
            var adminEmailInfo: EmailInfo = newEmailInfo(adminBasicEmailInfo)
            var adminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.STOREGENERATINGSTATICPAGES)
            var storeAdminUserEmailEventHandler: UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, this.abeClientInformation, storeFrontInterface)
            storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, storeAdminEmailInfo)
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, adminEmailInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtilOfStaticPagesRequestHelper.put(this.commonStrings.FAILURE, this, "email", e)

method generateStaticPages*(this: StaticPagesRequestHelper): string {.base, discardable.} =
        try:
            var contentType: string = AcceptableResponseGenerator.getInstance().get(this.request)
            var searchRequest: SearchRequest = newSearchRequest(nil, this.searchParams, this.xslFile, contentType, this.getPropertiesHashMap(), this.getPageContext())
            var success: string = ProductListingFactory.getInstance(searchRequest).generateAll(this.storeName)
            this.email()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtilOfStaticPagesRequestHelper.putF(success, this, "generateStaticPages()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to generate staticpages table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfStaticPagesRequestHelper.put(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e)
            return error

method makePublic*(this: StaticPagesRequestHelper): string {.base, discardable.} =
        try:
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.storeName)
            var fromAbPath: AbPath = newAbPath(jstr(storeFrontInterface.getTestHtmlPath()) & jstr(storeFrontInterface.getStaticPath()), StringUtil.getInstance().EMPTY_STRING)
            var toAbPath: AbPath = newAbPath(jstr(jstr(jstr(URLGLOBALS.getWebappPath()) & jstr(storeFrontInterface.getName())) & jstr(AbPathData.getInstance().SEPARATOR)) & jstr(storeFrontInterface.getStaticPath()), StringUtil.getInstance().EMPTY_STRING)
            FileUtil.getInstance().copy(fromAbPath, toAbPath)
            var success: string = "Made Public"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtilOfStaticPagesRequestHelper.putF(success, this, "makePublic()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to makePublic"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfStaticPagesRequestHelper.put(this.commonStrings.EXCEPTION, this, "makePublic()", e)
            return error

when declared(newStaticPagesRequestHelperHook2):
    newStaticPagesRequestHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): AbContext = newStaticPagesRequestHelper(propertiesHashMap, pageContext)

