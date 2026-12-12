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
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    PaymentProcessTag* = ref object of StoreValidationTransformTag
        logUtilOfPaymentProcessTag*: LogUtil

proc newPaymentProcessTag*(): PaymentProcessTag
proc initPaymentProcessTag*(this: PaymentProcessTag)
method process*(this: PaymentProcessTag): string {.discardable.}
method doStartTag*(this: PaymentProcessTag): int32 {.discardable.}

import admin/taghelpers/PaymentProcessHelperFactory as PaymentProcessHelperFactoryModule
export PaymentProcessHelperFactoryModule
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
proc initFieldsPaymentProcessTag(this: PaymentProcessTag) =
    this.logUtilOfPaymentProcessTag = LogUtil.getInstance()
    discard

proc initPaymentProcessTag*(this: PaymentProcessTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsPaymentProcessTag()
        discard

proc newPaymentProcessTag*(): PaymentProcessTag =
    result = jnewNamed(PaymentProcessTag(), "admin.tags.PaymentProcessTag")
    initPaymentProcessTag(result)

method process*(this: PaymentProcessTag): string {.discardable.} =
        try:
            var anyType: JObject = newPaymentProcessHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod(this.commonStrings.PROCESS, nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                    this.logUtilOfPaymentProcessTag.put("LicensingException", this, this.commonStrings.PROCESS, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtilOfPaymentProcessTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                raise e

method doStartTag*(this: PaymentProcessTag): int32 {.discardable.} =
        try:
            if this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0 or this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0 or this.getCommand().compareTo(GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0:
                this.pageContext.getOut().print(jstr(this.process()) & jstr("<br />"))
                if this.getCommand().compareTo(GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0:
                    return this.SKIP_BODY
                else:
                    return this.EVAL_BODY_INCLUDE
            else:
                raise newJException("Exception", "No Such Payment Processing Command")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newPaymentProcessTagHook0):
    newPaymentProcessTagHook0 = proc (): StoreValidationTransformTag = newPaymentProcessTag()

