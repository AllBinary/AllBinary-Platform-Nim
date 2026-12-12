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
# package tags.generic.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    PaymentTag* = ref object of StoreValidationTransformTag

proc newPaymentTag*(): PaymentTag
proc initPaymentTag*(this: PaymentTag)
method doStartTag*(this: PaymentTag): int32 {.discardable.}

import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initPaymentTag*(this: PaymentTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newPaymentTag*(): PaymentTag =
    result = jnewNamed(PaymentTag(), "tags.generic.payment.PaymentTag")
    initPaymentTag(result)

method doStartTag*(this: PaymentTag): int32 {.discardable.} =
        try:
            this.setName("Basic Payment View")
            this.setObjectFile("views.generic.payment.ValidationView")
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(PaymentData.VIEW) == 0 or this.getCommand().compareTo(PaymentData.CHANGE) == 0 or this.getCommand().compareTo(PaymentData.ADDNEW) == 0:
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    return this.EVAL_BODY_INCLUDE
                elif this.getCommand().compareTo(PaymentData.SELECT) == 0:
                    return this.EVAL_BODY_INCLUDE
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

when declared(newPaymentTagHook0):
    newPaymentTagHook0 = proc (): StoreValidationTransformTag = newPaymentTag()

