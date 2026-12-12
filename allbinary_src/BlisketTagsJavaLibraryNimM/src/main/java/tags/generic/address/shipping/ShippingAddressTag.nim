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
    ShippingAddressTag* = ref object of StoreValidationTransformTag
        value*: string

proc newShippingAddressTag*(): ShippingAddressTag
proc initShippingAddressTag*(this: ShippingAddressTag)
method doStartTag*(this: ShippingAddressTag): int32 {.discardable.}

import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


# Java field initializers run after the base initializer
proc initFieldsShippingAddressTag(this: ShippingAddressTag) =
    this.value = ""
    discard

proc initShippingAddressTag*(this: ShippingAddressTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsShippingAddressTag()
        discard

proc newShippingAddressTag*(): ShippingAddressTag =
    result = jnewNamed(ShippingAddressTag(), "tags.generic.address.shipping.ShippingAddressTag")
    initShippingAddressTag(result)

method doStartTag*(this: ShippingAddressTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.ViewShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.EditShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.NewShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.AddShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.DeleteShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(ShippingAddressData.SELECT) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.SelectShippingAddressesView")
                    discard
                elif this.getCommand().compareTo(ShippingAddressData.SETTOBILLINGADDRESS) == 0:
                    this.setName("Basic Shipping Address View")
                    this.setObjectFile("views.generic.address.shipping.SetShippingAddressesView")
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

when declared(newShippingAddressTagHook0):
    newShippingAddressTagHook0 = proc (): StoreValidationTransformTag = newShippingAddressTag()

