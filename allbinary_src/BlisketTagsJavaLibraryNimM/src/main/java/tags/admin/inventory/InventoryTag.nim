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
# package tags.admin.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    InventoryTag* = ref object of StoreValidationTransformTag

proc newInventoryTag*(): InventoryTag
proc initInventoryTag*(this: InventoryTag)
method doStartTag*(this: InventoryTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initInventoryTag*(this: InventoryTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newInventoryTag*(): InventoryTag =
    result = jnewNamed(InventoryTag(), "tags.admin.inventory.InventoryTag")
    initInventoryTag(result)

method doStartTag*(this: InventoryTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Add Inventory Item Validation View")
                    this.setObjectFile("views.admin.inventory.AddFileValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Delete Inventory Item Validation View")
                    this.setObjectFile("views.admin.inventory.DeleteFileValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Edit Inventory Item Validation View")
                    this.setObjectFile("views.admin.inventory.EditValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("New Inventory Item Validation View")
                    this.setObjectFile("views.admin.inventory.NewValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                    this.setName("Update Inventory Item Validation View")
                    this.setObjectFile("views.admin.inventory.UpdateFileValidationView")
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

when declared(newInventoryTagHook0):
    newInventoryTagHook0 = proc (): StoreValidationTransformTag = newInventoryTag()

