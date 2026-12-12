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
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    PaymentTag* = ref object of TableTag
        logUtilOfPaymentTag*: LogUtil
        storeName*: string
        propertiesHashMapOfPaymentTag*: HashMap

proc newPaymentTag*(): PaymentTag
proc initPaymentTag*(this: PaymentTag)
method setStoreName*(this: PaymentTag, value: string)
method select*(this: PaymentTag): string {.discardable.}
method doStartTag*(this: PaymentTag): int32 {.discardable.}

import admin/taghelpers/PaymentHelperFactory as PaymentHelperFactoryModule
export PaymentHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentTag(this: PaymentTag) =
    this.logUtilOfPaymentTag = LogUtil.getInstance()
    this.storeName = ""
    
    discard

proc initPaymentTag*(this: PaymentTag) =
        initTableTag(this)
        this.initFieldsPaymentTag()
        this.setTagHelperFactory(newPaymentHelperFactory())
        this.setTagRequestHelperFactory(newPaymentHelperFactory())

proc newPaymentTag*(): PaymentTag =
    result = jnewNamed(PaymentTag(), "admin.tags.PaymentTag")
    initPaymentTag(result)

method setStoreName*(this: PaymentTag, value: string) =
        this.storeName = value

method select*(this: PaymentTag): string {.discardable.} =
        try:
            var anyType: JObject = newPaymentHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("select", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to select Payment"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfPaymentTag.put(this.commonStrings.EXCEPTION, this, "selectPayment()", e)
                return error

method doStartTag*(this: PaymentTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                this.propertiesHashMapOfPaymentTag = StdUtil.getInstance().createHashMap()
                this.propertiesHashMapOfPaymentTag.put(StoreFrontData.getInstance().NAME, this.storeName)
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(PaymentData.SELECT) == 0:
                        var output: string = this.select()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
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

when declared(newPaymentTagHook0):
    newPaymentTagHook0 = proc (): TableTag = newPaymentTag()

