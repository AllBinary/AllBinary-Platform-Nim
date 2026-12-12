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
# package tags.generic.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    ShippingMethodsTag* = ref object of StoreValidationTransformTag

proc newShippingMethodsTag*(): ShippingMethodsTag
proc initShippingMethodsTag*(this: ShippingMethodsTag)
method doStartTag*(this: ShippingMethodsTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initShippingMethodsTag*(this: ShippingMethodsTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newShippingMethodsTag*(): ShippingMethodsTag =
    result = jnewNamed(ShippingMethodsTag(), "tags.generic.shipping.ShippingMethodsTag")
    initShippingMethodsTag(result)

method doStartTag*(this: ShippingMethodsTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                this.setName("Basic Shipping View")
                this.setObjectFile("views.generic.shipping.ValidationView")
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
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

when declared(newShippingMethodsTagHook0):
    newShippingMethodsTagHook0 = proc (): StoreValidationTransformTag = newShippingMethodsTag()

