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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/quoterequest/QuoteRequest as QuoteRequestModule
export QuoteRequestModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

#TWB - Am I missing the correct Quote Request? Probably not
type
    QuoteRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        quoteRequest*: QuoteRequest

proc newQuoteRequestHelper*(hashMap: HashMap, pageContext: PageContext): QuoteRequestHelper
proc initQuoteRequestHelper*(this: QuoteRequestHelper, hashMap: HashMap, pageContext: PageContext)
method isValid*(this: QuoteRequestHelper): bool {.base, discardable.}
method validationInfo*(this: QuoteRequestHelper): string {.base, discardable.}
method insert*(this: QuoteRequestHelper): string {.discardable.}
method update*(this: QuoteRequestHelper): string {.discardable.}
method delete*(this: QuoteRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory as QuoteRequestEntityFactoryModule
export QuoteRequestEntityFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestHelper(this: QuoteRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initQuoteRequestHelper*(this: QuoteRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsQuoteRequestHelper()
        var request: HttpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.quoteRequest = newQuoteRequest(this.weblisketSession.getUserName(), request)
        var storeName: string = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)

proc newQuoteRequestHelper*(hashMap: HashMap, pageContext: PageContext): QuoteRequestHelper =
    result = jnewNamed(QuoteRequestHelper(), "admin.taghelpers.QuoteRequestHelper")
    initQuoteRequestHelper(result, hashMap, pageContext)

method isValid*(this: QuoteRequestHelper): bool {.base, discardable.} =
        return this.quoteRequest.isValid()

method validationInfo*(this: QuoteRequestHelper): string {.base, discardable.} =
        return this.quoteRequest.validationInfo()

method insert*(this: QuoteRequestHelper): string {.discardable.} =
        try:
            var values: BasicArrayList = this.quoteRequest.toVector()
            QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().insert(values)
            var success: string = "New QuoteRequest Successfully added to the QuoteRequest Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "add()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add QuoteRequest"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e)
            return error

method update*(this: QuoteRequestHelper): string {.discardable.} =
        try:
            var values: HashMap = this.quoteRequest.toHashMap()
            QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().update(this.quoteRequest.getUserName(), values)
            var success: string = "New QuoteRequest Successfully updated"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update QuoteRequest"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method delete*(this: QuoteRequestHelper): string {.discardable.} =
        return this.commonStrings.NOT_IMPLEMENTED

when declared(newQuoteRequestHelperHook2):
    newQuoteRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newQuoteRequestHelper(hashMap, pageContext)

