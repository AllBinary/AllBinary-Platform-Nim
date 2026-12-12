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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    OrderTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        command*: string
        storeName*: string
        propertiesHashMap*: HashMap

proc newOrderTag*(): OrderTag
proc initOrderTag*(this: OrderTag)
method setCommand*(this: OrderTag, command: string)
method setStoreName*(this: OrderTag, value: string)
method process*(this: OrderTag): string {.discardable.}
method setPaymentGateway*(this: OrderTag): bool {.discardable.}
method doStartTag*(this: OrderTag): int32 {.discardable.}

import admin/taghelpers/OrderHelperFactory as OrderHelperFactoryModule
export OrderHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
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
proc initFieldsOrderTag(this: OrderTag) =
    this.logUtil = LogUtil.getInstance()
    this.command = ""
    this.storeName = ""
    
    discard

proc initOrderTag*(this: OrderTag) =
        initCustomTagSupport(this)
        this.initFieldsOrderTag()
        discard

proc newOrderTag*(): OrderTag =
    result = jnewNamed(OrderTag(), "admin.tags.OrderTag")
    initOrderTag(result)

method setCommand*(this: OrderTag, command: string) =
        this.command = command

method setStoreName*(this: OrderTag, value: string) =
        this.storeName = value

method process*(this: OrderTag): string {.discardable.} =
        try:
            var anyType: JObject = newOrderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod(this.commonStrings.PROCESS, nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to Process Order: "
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                return error

method setPaymentGateway*(this: OrderTag): bool {.discardable.} =
        try:
            var anyType: JObject = newOrderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("setPaymentGateway", nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to setPaymentGateway for Order"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "setPaymentGateway()", e)
                return false

method doStartTag*(this: OrderTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.command)):
                this.propertiesHashMap = StdUtil.getInstance().createHashMap()
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
                if jCompareTo(this.command, GLOBALS2.PROCESS) == 0:
                    this.process()
                    discard
                elif jCompareTo(this.command, PaymentGatewayData.NAME.toString()) == 0:
                    if this.setPaymentGateway() == true:
                        return TagSupport.EVAL_BODY_INCLUDE
            return TagSupport.SKIP_BODY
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

when declared(newOrderTagHook0):
    newOrderTagHook0 = proc (): CustomTagSupport = newOrderTag()

