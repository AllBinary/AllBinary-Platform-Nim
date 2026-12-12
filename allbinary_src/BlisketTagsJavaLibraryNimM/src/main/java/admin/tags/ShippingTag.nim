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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    ShippingTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        command*: string
        storeName*: string
        propertiesHashMap*: HashMap

proc newShippingTag*(): ShippingTag
proc initShippingTag*(this: ShippingTag)
method setCommand*(this: ShippingTag, command: string)
method setStoreName*(this: ShippingTag, value: string)
method setShippingType*(this: ShippingTag): string {.discardable.}
method doStartTag*(this: ShippingTag): int32 {.discardable.}

import admin/taghelpers/ShippingHelperFactory as ShippingHelperFactoryModule
export ShippingHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingTag(this: ShippingTag) =
    this.logUtil = LogUtil.getInstance()
    this.command = ""
    this.storeName = ""
    
    discard

proc initShippingTag*(this: ShippingTag) =
        initCustomTagSupport(this)
        this.initFieldsShippingTag()
        discard

proc newShippingTag*(): ShippingTag =
    result = jnewNamed(ShippingTag(), "admin.tags.ShippingTag")
    initShippingTag(result)

method setCommand*(this: ShippingTag, command: string) =
        this.command = command

method setStoreName*(this: ShippingTag, value: string) =
        this.storeName = value

method setShippingType*(this: ShippingTag): string {.discardable.} =
        try:
            var anyType: JObject = newShippingHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("setShippingType", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to view Shipping Type"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "setShippingType()", e)
                return error

method doStartTag*(this: ShippingTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.command)):
                this.propertiesHashMap = StdUtil.getInstance().createHashMap()
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
                if jCompareTo(this.command, GLOBALS2.SETSHIPPINGTYPE) == 0:
                    this.setShippingType()
            return CustomTagSupport.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY

when declared(newShippingTagHook0):
    newShippingTagHook0 = proc (): CustomTagSupport = newShippingTag()

