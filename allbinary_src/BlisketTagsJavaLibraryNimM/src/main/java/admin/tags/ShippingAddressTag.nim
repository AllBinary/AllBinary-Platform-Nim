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
    ShippingAddressTag* = ref object of TableTag
        logUtilOfShippingAddressTag*: LogUtil
        value*: string

proc newShippingAddressTag*(): ShippingAddressTag
proc initShippingAddressTag*(this: ShippingAddressTag)
method setValue*(this: ShippingAddressTag, value: string)
method set*(this: ShippingAddressTag): string {.discardable.}
method setToBillingAddress*(this: ShippingAddressTag): string {.discardable.}
method doStartTag*(this: ShippingAddressTag): int32 {.discardable.}

import admin/taghelpers/ShippingAddressHelperFactory as ShippingAddressHelperFactoryModule
export ShippingAddressHelperFactoryModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingAddressTag(this: ShippingAddressTag) =
    this.logUtilOfShippingAddressTag = LogUtil.getInstance()
    this.value = ""
    discard

proc initShippingAddressTag*(this: ShippingAddressTag) =
        initTableTag(this)
        this.initFieldsShippingAddressTag()
        this.setTagHelperFactory(newShippingAddressHelperFactory())
        this.setTagRequestHelperFactory(newShippingAddressHelperFactory())

proc newShippingAddressTag*(): ShippingAddressTag =
    result = jnewNamed(ShippingAddressTag(), "admin.tags.ShippingAddressTag")
    initShippingAddressTag(result)

method setValue*(this: ShippingAddressTag, value: string) =
        this.value = value

method set*(this: ShippingAddressTag): string {.discardable.} =
        try:
            var anyType: JObject = newShippingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("set", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to set Shipping Address"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfShippingAddressTag.put(this.commonStrings.EXCEPTION, this, "set()", e)
                return error

method setToBillingAddress*(this: ShippingAddressTag): string {.discardable.} =
        try:
            var anyType: JObject = newShippingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("setToBillingAddress", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed Setting Shipping address to Billing Address"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfShippingAddressTag.put(this.commonStrings.EXCEPTION, this, "setShippingAddressToBillingAddress()", e)
                return error

method doStartTag*(this: ShippingAddressTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(ShippingAddressData.SELECT) == 0:
                        this.set()
                        return this.EVAL_BODY_INCLUDE
                    elif this.getCommand().compareTo(ShippingAddressData.SETTOBILLINGADDRESS) == 0:
                        this.setToBillingAddress()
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

when declared(newShippingAddressTagHook0):
    newShippingAddressTagHook0 = proc (): TableTag = newShippingAddressTag()

