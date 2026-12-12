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
    PaymentGatewayTag* = ref object of TableTag
        logUtilOfPaymentGatewayTag*: LogUtil

proc newPaymentGatewayTag*(): PaymentGatewayTag
proc initPaymentGatewayTag*(this: PaymentGatewayTag)
method process*(this: PaymentGatewayTag): string {.discardable.}
method doStartTag*(this: PaymentGatewayTag): int32 {.discardable.}

import admin/taghelpers/PaymentGatewayHelperFactory as PaymentGatewayHelperFactoryModule
export PaymentGatewayHelperFactoryModule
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
proc initFieldsPaymentGatewayTag(this: PaymentGatewayTag) =
    this.logUtilOfPaymentGatewayTag = LogUtil.getInstance()
    discard

proc initPaymentGatewayTag*(this: PaymentGatewayTag) =
        initTableTag(this)
        this.initFieldsPaymentGatewayTag()
        this.setTagHelperFactory(newPaymentGatewayHelperFactory())
        this.setTagRequestHelperFactory(newPaymentGatewayHelperFactory())

proc newPaymentGatewayTag*(): PaymentGatewayTag =
    result = jnewNamed(PaymentGatewayTag(), "admin.tags.PaymentGatewayTag")
    initPaymentGatewayTag(result)

method process*(this: PaymentGatewayTag): string {.discardable.} =
        try:
            var anyType: JObject = newPaymentGatewayHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod(this.commonStrings.PROCESS, nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                this.logUtilOfPaymentGatewayTag.put("LicensingException", this, this.commonStrings.PROCESS, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfPaymentGatewayTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                raise e

method doStartTag*(this: PaymentGatewayTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0 or this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0 or this.getCommand().compareTo(GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0:
                    var output: string = this.process()
                    block:
                        this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                    if this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0:
                        return this.SKIP_BODY
                    else:
                        return this.EVAL_BODY_INCLUDE
                else:
                    return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return TableTag.SKIP_BODY

when declared(newPaymentGatewayTagHook0):
    newPaymentGatewayTagHook0 = proc (): TableTag = newPaymentGatewayTag()

