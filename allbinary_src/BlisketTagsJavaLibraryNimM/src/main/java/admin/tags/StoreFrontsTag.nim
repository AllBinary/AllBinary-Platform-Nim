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
    StoreFrontsTag* = ref object of TableTag
        logUtilOfStoreFrontsTag*: LogUtil

proc newStoreFrontsTag*(): StoreFrontsTag
proc initStoreFrontsTag*(this: StoreFrontsTag)
method generateSelect*(this: StoreFrontsTag): string {.discardable.}
method install*(this: StoreFrontsTag): string {.discardable.}
method sendStoreCreatedEmails*(this: StoreFrontsTag): string {.discardable.}
method doStartTag*(this: StoreFrontsTag): int32 {.discardable.}

import admin/taghelpers/StoreFrontsHelperFactory as StoreFrontsHelperFactoryModule
export StoreFrontsHelperFactoryModule
import admin/taghelpers/StoreFrontsRequestHelperFactory as StoreFrontsRequestHelperFactoryModule
export StoreFrontsRequestHelperFactoryModule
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
proc initFieldsStoreFrontsTag(this: StoreFrontsTag) =
    this.logUtilOfStoreFrontsTag = LogUtil.getInstance()
    discard

proc initStoreFrontsTag*(this: StoreFrontsTag) =
        initTableTag(this)
        this.initFieldsStoreFrontsTag()
        this.setTagHelperFactory(newStoreFrontsHelperFactory())
        this.setTagRequestHelperFactory(newStoreFrontsRequestHelperFactory())

proc newStoreFrontsTag*(): StoreFrontsTag =
    result = jnewNamed(StoreFrontsTag(), "admin.tags.StoreFrontsTag")
    initStoreFrontsTag(result)

method generateSelect*(this: StoreFrontsTag): string {.discardable.} =
        try:
            var anyType: JObject = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("generateSelect", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to generate storefronts select"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfStoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e)
                return error

method install*(this: StoreFrontsTag): string {.discardable.} =
        try:
            var anyType: JObject = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("install", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to generate storefronts select"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfStoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e)
                return error

method sendStoreCreatedEmails*(this: StoreFrontsTag): string {.discardable.} =
        try:
            var anyType: JObject = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("sendStoreCreatedEmails", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to send email"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfStoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "sendStoreCreatedEmails()", e)
                return error

method doStartTag*(this: StoreFrontsTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    var storeFrontData: StoreFrontData = StoreFrontData.getInstance()
                    if this.getCommand().compareTo(storeFrontData.SELECT) == 0:
                        this.pageContext.getOut().print(this.generateSelect())
                        discard
                    elif this.getCommand().compareTo(storeFrontData.INSTALL) == 0:
                        this.getPropertiesHashMap().put("current", this.getCurrent())
                        this.getPropertiesHashMap().put("total", this.getTotal())
                        if this.getCurrent().intValue() == this.getTotal().intValue():
                            return TagSupport.EVAL_BODY_INCLUDE
                        this.install()
                        discard
                    elif this.getCommand().compareTo(storeFrontData.INSTALL_COMPLETE) == 0:
                        this.sendStoreCreatedEmails()
                        discard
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

when declared(newStoreFrontsTagHook0):
    newStoreFrontsTagHook0 = proc (): TableTag = newStoreFrontsTag()

