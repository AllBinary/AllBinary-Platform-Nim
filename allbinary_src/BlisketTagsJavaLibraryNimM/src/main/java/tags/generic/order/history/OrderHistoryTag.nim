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
# package tags.generic.order.history

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    OrderHistoryTag* = ref object of StoreValidationTransformTag
        logUtilOfOrderHistoryTag*: LogUtil
        status*: string

proc newOrderHistoryTag*(): OrderHistoryTag
proc initOrderHistoryTag*(this: OrderHistoryTag)
method setStatus*(this: OrderHistoryTag, value: string)
method setOrderStatus*(this: OrderHistoryTag): string {.discardable.}
method doStartTag*(this: OrderHistoryTag): int32 {.discardable.}

import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import taghelpers/OrderHistoryHelperFactory as OrderHistoryHelperFactoryModule
export OrderHistoryHelperFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryTag(this: OrderHistoryTag) =
    this.logUtilOfOrderHistoryTag = LogUtil.getInstance()
    this.status = ""
    discard

proc initOrderHistoryTag*(this: OrderHistoryTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsOrderHistoryTag()
        discard

proc newOrderHistoryTag*(): OrderHistoryTag =
    result = jnewNamed(OrderHistoryTag(), "tags.generic.order.history.OrderHistoryTag")
    initOrderHistoryTag(result)

method setStatus*(this: OrderHistoryTag, value: string) =
        this.status = value

method setOrderStatus*(this: OrderHistoryTag): string {.discardable.} =
        try:
            var anyType: JObject = newOrderHistoryHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("setOrderStatus", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to view order table"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfOrderHistoryTag.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e)
                return error

method doStartTag*(this: OrderHistoryTag): int32 {.discardable.} =
        try:
            this.setName("Basic Order History View")
            this.setObjectFile("views.generic.order.history.ValidationView")
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(OrderHistoryData.SETSTATUS) == 0:
                    this.getPropertiesHashMap().put(OrderHistoryData.STATUS, this.status)
                    this.pageContext.getOut().print(this.setOrderStatus())
                    discard
                elif this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return StoreValidationTransformTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return StoreValidationTransformTag.SKIP_BODY

when declared(newOrderHistoryTagHook0):
    newOrderHistoryTagHook0 = proc (): StoreValidationTransformTag = newOrderHistoryTag()

