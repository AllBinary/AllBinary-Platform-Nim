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
# package tags.generic.address.billing

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    BillingAddressTag* = ref object of StoreValidationTransformTag

proc newBillingAddressTag*(): BillingAddressTag
proc initBillingAddressTag*(this: BillingAddressTag)
method doStartTag*(this: BillingAddressTag): int32 {.discardable.}

import org/allbinary/business/user/address/BillingAddressData as BillingAddressDataModule
export BillingAddressDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initBillingAddressTag*(this: BillingAddressTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newBillingAddressTag*(): BillingAddressTag =
    result = jnewNamed(BillingAddressTag(), "tags.generic.address.billing.BillingAddressTag")
    initBillingAddressTag(result)

method doStartTag*(this: BillingAddressTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.ValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.EditValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.NewValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.AddValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.DeleteValidationView")
                    discard
                elif this.getCommand().compareTo(BillingAddressData.SELECT) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.SelectValidationView")
                    discard
                elif this.getCommand().compareTo(BillingAddressData.SETTOSHIPPINGADDRESS) == 0:
                    this.setName("Basic Billing Address View")
                    this.setObjectFile("views.generic.address.billing.SetValidationView")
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

when declared(newBillingAddressTagHook0):
    newBillingAddressTagHook0 = proc (): StoreValidationTransformTag = newBillingAddressTag()

