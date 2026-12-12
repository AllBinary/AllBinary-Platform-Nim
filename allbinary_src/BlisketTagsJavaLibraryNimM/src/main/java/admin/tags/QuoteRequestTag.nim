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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    QuoteRequestTag* = ref object of TableTag
        logUtilOfQuoteRequestTag*: LogUtil
        storeName*: string

proc newQuoteRequestTag*(): QuoteRequestTag
proc initQuoteRequestTag*(this: QuoteRequestTag)
method setStoreName*(this: QuoteRequestTag, storeName: string)
method email*(this: QuoteRequestTag): string {.discardable.}
method doStartTag*(this: QuoteRequestTag): int32 {.discardable.}

import admin/taghelpers/QuoteHelperFactory as QuoteHelperFactoryModule
export QuoteHelperFactoryModule
import admin/taghelpers/QuoteRequestHelperFactory as QuoteRequestHelperFactoryModule
export QuoteRequestHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestTag(this: QuoteRequestTag) =
    this.logUtilOfQuoteRequestTag = LogUtil.getInstance()
    this.storeName = ""
    discard

proc initQuoteRequestTag*(this: QuoteRequestTag) =
        initTableTag(this)
        this.initFieldsQuoteRequestTag()
        this.setTagHelperFactory(newQuoteHelperFactory())
        this.setTagRequestHelperFactory(newQuoteRequestHelperFactory())

proc newQuoteRequestTag*(): QuoteRequestTag =
    result = jnewNamed(QuoteRequestTag(), "admin.tags.QuoteRequestTag")
    initQuoteRequestTag(result)

method setStoreName*(this: QuoteRequestTag, storeName: string) =
        this.storeName = storeName

method email*(this: QuoteRequestTag): string {.discardable.} =
        try:
            var anyType: JObject = newQuoteHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("email", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to send QuoteRequest emails"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfQuoteRequestTag.put(this.commonStrings.EXCEPTION, this, "sendEmail()", e)
                return error

method doStartTag*(this: QuoteRequestTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName)
                if this.getCommand().compareTo("EMAIL") == 0:
                    this.email()
                    return this.EVAL_BODY_INCLUDE
                else:
                    return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY

when declared(newQuoteRequestTagHook0):
    newQuoteRequestTagHook0 = proc (): TableTag = newQuoteRequestTag()

