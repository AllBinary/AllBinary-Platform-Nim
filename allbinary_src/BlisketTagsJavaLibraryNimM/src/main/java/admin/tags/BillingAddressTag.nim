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
    BillingAddressTag* = ref object of TableTag
        logUtilOfBillingAddressTag*: LogUtil
        value*: string

proc newBillingAddressTag*(): BillingAddressTag
proc initBillingAddressTag*(this: BillingAddressTag)
method setValue*(this: BillingAddressTag, value: string)
method set*(this: BillingAddressTag): string {.discardable.}
method setToShippingAddress*(this: BillingAddressTag): string {.discardable.}
method doStartTag*(this: BillingAddressTag): int32 {.discardable.}

import admin/taghelpers/BillingAddressHelperFactory as BillingAddressHelperFactoryModule
export BillingAddressHelperFactoryModule
import org/allbinary/business/user/address/BillingAddressData as BillingAddressDataModule
export BillingAddressDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBillingAddressTag(this: BillingAddressTag) =
    this.logUtilOfBillingAddressTag = LogUtil.getInstance()
    this.value = ""
    discard

proc initBillingAddressTag*(this: BillingAddressTag) =
        initTableTag(this)
        this.initFieldsBillingAddressTag()
        this.setTagHelperFactory(newBillingAddressHelperFactory())
        this.setTagRequestHelperFactory(newBillingAddressHelperFactory())

proc newBillingAddressTag*(): BillingAddressTag =
    result = jnewNamed(BillingAddressTag(), "admin.tags.BillingAddressTag")
    initBillingAddressTag(result)

method setValue*(this: BillingAddressTag, value: string) =
        this.value = value

method set*(this: BillingAddressTag): string {.discardable.} =
        try:
            var anyType: JObject = newBillingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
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
                var error: string = "Failed to set billing Address"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfBillingAddressTag.put(this.commonStrings.EXCEPTION, this, "set()", e)
                return error

method setToShippingAddress*(this: BillingAddressTag): string {.discardable.} =
        try:
            var anyType: JObject = newBillingAddressHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("setToShippingAddress", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to Set Billing address to Shipping Address"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfBillingAddressTag.put(this.commonStrings.EXCEPTION, this, "setToShippingAddress()", e)
                return error

method doStartTag*(this: BillingAddressTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(BillingAddressData.SELECT) == 0:
                        this.set()
                        return this.EVAL_BODY_INCLUDE
                    elif this.getCommand().compareTo(BillingAddressData.SETTOSHIPPINGADDRESS) == 0:
                        this.setToShippingAddress()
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

when declared(newBillingAddressTagHook0):
    newBillingAddressTagHook0 = proc (): TableTag = newBillingAddressTag()

