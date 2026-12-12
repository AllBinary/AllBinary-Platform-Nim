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
# package tags.generic.address.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    TaxAddressTag* = ref object of StoreValidationTransformTag

proc newTaxAddressTag*(): TaxAddressTag
proc initTaxAddressTag*(this: TaxAddressTag)
method doStartTag*(this: TaxAddressTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initTaxAddressTag*(this: TaxAddressTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newTaxAddressTag*(): TaxAddressTag =
    result = jnewNamed(TaxAddressTag(), "tags.generic.address.shipping.TaxAddressTag")
    initTaxAddressTag(result)

method doStartTag*(this: TaxAddressTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.TaxValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.NewValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.AddTaxValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.UpdateTaxValidationView")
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

when declared(newTaxAddressTagHook0):
    newTaxAddressTagHook0 = proc (): StoreValidationTransformTag = newTaxAddressTag()

