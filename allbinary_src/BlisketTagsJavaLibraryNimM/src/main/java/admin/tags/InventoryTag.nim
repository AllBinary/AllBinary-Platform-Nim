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
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    InventoryTag* = ref object of TableTag
        storeName*: string

proc newInventoryTag*(): InventoryTag
proc initInventoryTag*(this: InventoryTag)
method setStoreName*(this: InventoryTag, value: string)
method doStartTag*(this: InventoryTag): int32 {.discardable.}

import admin/taghelpers/InventoryHelperFactory as InventoryHelperFactoryModule
export InventoryHelperFactoryModule
import admin/taghelpers/InventoryRequestHelperFactory as InventoryRequestHelperFactoryModule
export InventoryRequestHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import admin/tags/ParentInventoryTagHelper as ParentInventoryTagHelperModule
export ParentInventoryTagHelperModule
import admin/tags/AbTagData as AbTagDataModule
export AbTagDataModule


# Java field initializers run after the base initializer
proc initFieldsInventoryTag(this: InventoryTag) =
    this.storeName = ""
    discard

proc initInventoryTag*(this: InventoryTag) =
        initTableTag(this)
        this.initFieldsInventoryTag()
        this.setTagHelperFactory(newInventoryHelperFactory())
        this.setTagRequestHelperFactory(newInventoryRequestHelperFactory())

proc newInventoryTag*(): InventoryTag =
    result = jnewNamed(InventoryTag(), "admin.tags.InventoryTag")
    initInventoryTag(result)

method setStoreName*(this: InventoryTag, value: string) =
        this.storeName = value

method doStartTag*(this: InventoryTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(GLOBALS2.BACKUP) != 0 and this.getCommand().compareTo(GLOBALS2.RESTORE) != 0 and this.getCommand().compareTo(this.commonStrings.CREATE) != 0 and this.getCommand().compareTo(this.commonStrings.DROP) != 0:
                        var parentTag: Tag = this.getParent()
                        ParentInventoryTagHelper.getInstance().isValid(this, parentTag)
                        this.getPropertiesHashMap().put(AbTagData.PARENT, parentTag)
                        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName)
                    return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return TableTag.SKIP_BODY

when declared(newInventoryTagHook0):
    newInventoryTagHook0 = proc (): TableTag = newInventoryTag()

