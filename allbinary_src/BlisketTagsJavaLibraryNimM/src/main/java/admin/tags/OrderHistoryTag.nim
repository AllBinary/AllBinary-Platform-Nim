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
    OrderHistoryTag* = ref object of TableTag
        logUtilOfOrderHistoryTag*: LogUtil
        status*: string

proc newOrderHistoryTag*(): OrderHistoryTag
proc initOrderHistoryTag*(this: OrderHistoryTag)
method setStatus*(this: OrderHistoryTag, value: string)
method setOrderStatus*(this: OrderHistoryTag): string {.discardable.}
method doStartTag*(this: OrderHistoryTag): int32 {.discardable.}

import admin/taghelpers/OrderHistoryHelperFactory as OrderHistoryHelperFactoryModule
export OrderHistoryHelperFactoryModule
import admin/taghelpers/OrderHistoryRequestHelperFactory as OrderHistoryRequestHelperFactoryModule
export OrderHistoryRequestHelperFactoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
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
        initTableTag(this)
        this.initFieldsOrderHistoryTag()
        this.setTagHelperFactory(newOrderHistoryHelperFactory())
        this.setTagRequestHelperFactory(newOrderHistoryRequestHelperFactory())

proc newOrderHistoryTag*(): OrderHistoryTag =
    result = jnewNamed(OrderHistoryTag(), "admin.tags.OrderHistoryTag")
    initOrderHistoryTag(result)

method setStatus*(this: OrderHistoryTag, value: string) =
        this.status = value

method setOrderStatus*(this: OrderHistoryTag): string {.discardable.} =
        try:
            var request: HttpServletRequest = HttpServletRequest(JObject(this.pageContext.getRequest()))
            var anyType: JObject = newOrderHistoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            if (jIsNil(this.status)):
                var helperClass: string = jClassName(anyType)
                var `method`: Method = helperClass.getMethod("setOrderStatus", nil)
                var jresult: string = jCastString(`method`.invoke(anyType, nil))
                return jresult
            else:
                var helperClass: string = jClassName(anyType)
                var methodParams: JArray[string] = newJArrayFrom[string]([jClassName(this.status)])
                var `method`: Method = helperClass.getMethod("setOrderStatus", methodParams)
                var methodArgs: JArray[JObject] = newJArrayFromRefs[JObject](this.status)
                var jresult: string = jCastString(`method`.invoke(anyType, methodArgs))
                return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to set Order Status"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfOrderHistoryTag.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e)
                return error

method doStartTag*(this: OrderHistoryTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    this.getPropertiesHashMap().put(OrderHistoryData.STATUS, this.status)
                    if this.getCommand().compareTo(OrderHistoryData.SETSTATUS) == 0:
                        this.setOrderStatus()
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

when declared(newOrderHistoryTagHook0):
    newOrderHistoryTagHook0 = proc (): TableTag = newOrderHistoryTag()

