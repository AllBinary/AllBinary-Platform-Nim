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
    DownloadItemsTag* = ref object of TableTag

proc newDownloadItemsTag*(): DownloadItemsTag
proc initDownloadItemsTag*(this: DownloadItemsTag)
method doStartTag*(this: DownloadItemsTag): int32 {.discardable.}

import admin/taghelpers/DownloadItemsHelperFactory as DownloadItemsHelperFactoryModule
export DownloadItemsHelperFactoryModule
import admin/taghelpers/DownloadItemsRequestHelperFactory as DownloadItemsRequestHelperFactoryModule
export DownloadItemsRequestHelperFactoryModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import admin/tags/ParentInventoryTagHelper as ParentInventoryTagHelperModule
export ParentInventoryTagHelperModule
import admin/tags/AbTagData as AbTagDataModule
export AbTagDataModule


proc initDownloadItemsTag*(this: DownloadItemsTag) =
        initTableTag(this)
        this.setTagHelperFactory(newDownloadItemsHelperFactory())
        this.setTagRequestHelperFactory(newDownloadItemsRequestHelperFactory())

proc newDownloadItemsTag*(): DownloadItemsTag =
    result = jnewNamed(DownloadItemsTag(), "admin.tags.DownloadItemsTag")
    initDownloadItemsTag(result)

method doStartTag*(this: DownloadItemsTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(GLOBALS2.BACKUP) != 0 and this.getCommand().compareTo(GLOBALS2.RESTORE) != 0 and this.getCommand().compareTo(this.commonStrings.CREATE) != 0 and this.getCommand().compareTo(this.commonStrings.DROP) != 0:
                        var parentTag: Tag = this.getParent()
                        ParentInventoryTagHelper.getInstance().isValid(this, parentTag)
                        this.getPropertiesHashMap().put(AbTagData.PARENT, parentTag)
                    return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return TableTag.SKIP_BODY

when declared(newDownloadItemsTagHook0):
    newDownloadItemsTagHook0 = proc (): TableTag = newDownloadItemsTag()

