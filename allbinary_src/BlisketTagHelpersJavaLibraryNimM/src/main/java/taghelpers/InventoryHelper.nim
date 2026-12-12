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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule

type
    InventoryHelper* = ref object of TagHelper
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        weblisketSession*: WeblisketSession
        response*: HttpServletResponse
        request*: HttpServletRequest
        streetAddress*: StreetAddress
        id*: string
        searchRequest*: SearchRequest

proc newInventoryHelper*(propertiesHashMap: HashMap, pageContext: PageContext): InventoryHelper
proc initInventoryHelper*(this: InventoryHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method getFormData*(this: InventoryHelper) {.base.}
method viewSummary*(this: InventoryHelper): string {.base, discardable.}
method search*(this: InventoryHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/http/AcceptableResponseGenerator as AcceptableResponseGeneratorModule
export AcceptableResponseGeneratorModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import views/admin/inventory/listings/InventoryViewFactory as InventoryViewFactoryModule
export InventoryViewFactoryModule
import views/admin/inventory/listings/InventoryViewSearchInterface as InventoryViewSearchInterfaceModule
export InventoryViewSearchInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInventoryHelper(this: InventoryHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    
    
    
    this.id = ""
    
    discard

proc initInventoryHelper*(this: InventoryHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsInventoryHelper()
        this.response = HttpServletResponse(JObject(pageContext.getResponse()))
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        var storeName: string = jCastString(propertiesHashMap.get(StoreFrontData.getInstance().NAME))
        var xslFile: string = jCastString(propertiesHashMap.get(TransformInfoData.getInstance().TEMPLATEFILENAME))
        if (not jIsNil(storeName)):
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(storeName)
            var contentType: string = AcceptableResponseGenerator.getInstance().get(this.request)
            var searchParams: SearchParams = newSearchParams(this.request)
            this.searchRequest = newSearchRequest(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext)
        this.getFormData()

proc newInventoryHelper*(propertiesHashMap: HashMap, pageContext: PageContext): InventoryHelper =
    result = jnewNamed(InventoryHelper(), "taghelpers.InventoryHelper")
    initInventoryHelper(result, propertiesHashMap, pageContext)

method getFormData*(this: InventoryHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)

method viewSummary*(this: InventoryHelper): string {.base, discardable.} =
        try:
            var inventoryViewSearchInterface: InventoryViewSearchInterface = InventoryViewFactory.getInstance(this.searchRequest)
            var jresult: string = inventoryViewSearchInterface.getProduct(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfull Inventory View Summary", this, "viewSummary()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to View Summary"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewSummary()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br>")

method search*(this: InventoryHelper): string {.base, discardable.} =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            var keywords: string = jCastString(this.searchRequest.getParams().get().get(this.basicItemData.KEYWORDS))
            if (jIsNil(keywords)) or jCompareTo(keywords, stringUtil.EMPTY_STRING) == 0:
                return "Please enter a keyword in the search field above the Search button."
            var inventoryViewSearchInterface: InventoryViewSearchInterface = InventoryViewFactory.getInstance(this.searchRequest)
            var jresult: string = inventoryViewSearchInterface.searchSingleDynamicPage()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to search Inventory by keyword"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "searchSingleDynamicPage()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br>")

when declared(newInventoryHelperHook2):
    newInventoryHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TagHelper = newInventoryHelper(propertiesHashMap, pageContext)

