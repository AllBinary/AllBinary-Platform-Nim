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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    DownloadItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        downloadableItem*: DownloadableItem

proc newDownloadItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): DownloadItemsRequestHelper
proc initDownloadItemsRequestHelper*(this: DownloadItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method insert*(this: DownloadItemsRequestHelper): string {.discardable.}
method delete*(this: DownloadItemsRequestHelper): string {.discardable.}
method update*(this: DownloadItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import admin/tags/AbTagData as AbTagDataModule
export AbTagDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory as DownloadItemsEntityFactoryModule
export DownloadItemsEntityFactoryModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import tags/HelperTag as HelperTagModule
export HelperTagModule
import views/admin/inventory/download/DownloadableInventoryItemView as DownloadableInventoryItemViewModule
export DownloadableInventoryItemViewModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/InventoryItemViewParentTagHelper as InventoryItemViewParentTagHelperModule
export InventoryItemViewParentTagHelperModule


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsRequestHelper(this: DownloadItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initDownloadItemsRequestHelper*(this: DownloadItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsDownloadItemsRequestHelper()
        var inventoryTag: HelperTag = HelperTag(JObject(hashMap.get(AbTagData.PARENT)))
        var inventoryItemViewParentTagHelper: InventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper.getInstance()
        var downloadableInventoryItemView: DownloadableInventoryItemView = inventoryItemViewParentTagHelper.getDownloadableInventoryItemView(inventoryTag)
        this.downloadableItem = downloadableInventoryItemView.getDownloadableItem()

proc newDownloadItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): DownloadItemsRequestHelper =
    result = jnewNamed(DownloadItemsRequestHelper(), "admin.taghelpers.DownloadItemsRequestHelper")
    initDownloadItemsRequestHelper(result, hashMap, pageContext)

method insert*(this: DownloadItemsRequestHelper): string {.discardable.} =
        try:
            var vector: BasicArrayList = this.downloadableItem.toVector()
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().insert(vector)
            var success: string = jstr(jstr("Successfully inserted ") & jstr(this.downloadableItem.getId())) & jstr(" into downloaditems table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to insert ") & jstr(this.downloadableItem.getId())) & jstr(" into downloaditems table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e)
            return error

method delete*(this: DownloadItemsRequestHelper): string {.discardable.} =
        try:
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().delete(this.downloadableItem.getId())
            var success: string = "Successfully deleted"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: DownloadItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Successful"
            var values: HashMap = this.downloadableItem.toHashMap()
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(jstr(jstr(this.downloadableItem.getId()) & jstr(CommonSeps.getInstance().SPACE)) & jstr(success), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.downloadableItem.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newDownloadItemsRequestHelperHook2):
    newDownloadItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newDownloadItemsRequestHelper(hashMap, pageContext)

