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
# package tags.admin.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    StoreFrontTag* = ref object of StoreValidationTransformTag

proc newStoreFrontTag*(): StoreFrontTag
proc initStoreFrontTag*(this: StoreFrontTag)
method doStartTag*(this: StoreFrontTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initStoreFrontTag*(this: StoreFrontTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newStoreFrontTag*(): StoreFrontTag =
    result = jnewNamed(StoreFrontTag(), "tags.admin.storefront.StoreFrontTag")
    initStoreFrontTag(result)

method doStartTag*(this: StoreFrontTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Add Validation StoreFront View")
                    this.setObjectFile("views.admin.storefront.AddValidationStoreFrontView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Edit Validation StoreFront View")
                    this.setObjectFile("views.admin.storefront.EditValidationStoreFrontView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                    this.setName("Update Validation StoreFront View")
                    this.setObjectFile("views.admin.storefront.UpdateValidationStoreFrontView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Delete Validation StoreFront View")
                    this.setObjectFile("views.admin.storefront.DeleteValidationStoreFrontView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.BACKUP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(GLOBALS2.RESTORE) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.DROP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.CREATE) == 0:
                    raise newJException("Exception", "View not implemented")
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

when declared(newStoreFrontTagHook0):
    newStoreFrontTagHook0 = proc (): StoreValidationTransformTag = newStoreFrontTag()

