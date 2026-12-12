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
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    InventoryRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        itemInterface*: ItemInterface

proc newInventoryRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): InventoryRequestHelper
proc initInventoryRequestHelper*(this: InventoryRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method insert*(this: InventoryRequestHelper): string {.discardable.}
method delete*(this: InventoryRequestHelper): string {.discardable.}
method update*(this: InventoryRequestHelper): string {.discardable.}
method getItemInterface*(this: InventoryRequestHelper): ItemInterface {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import admin/tags/AbTagData as AbTagDataModule
export AbTagDataModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import tags/HelperTag as HelperTagModule
export HelperTagModule
import views/admin/inventory/InventoryItemView as InventoryItemViewModule
export InventoryItemViewModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/InventoryItemViewParentTagHelper as InventoryItemViewParentTagHelperModule
export InventoryItemViewParentTagHelperModule


# Java field initializers run after the base initializer
proc initFieldsInventoryRequestHelper(this: InventoryRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    discard

proc initInventoryRequestHelper*(this: InventoryRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsInventoryRequestHelper()
        var inventoryTag: HelperTag = HelperTag(JObject(propertiesHashMap.get(AbTagData.PARENT)))
        var itemView: InventoryItemView = InventoryItemViewParentTagHelper.getInstance().getInventoryItemView(inventoryTag)
        this.itemInterface = itemView.getItemInterface()

proc newInventoryRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): InventoryRequestHelper =
    result = jnewNamed(InventoryRequestHelper(), "admin.taghelpers.InventoryRequestHelper")
    initInventoryRequestHelper(result, propertiesHashMap, pageContext)

method insert*(this: InventoryRequestHelper): string {.discardable.} =
        try:
            var dataMappingInterface: TableMappingInterface = TableMappingInterface(JObject(this.getItemInterface()))
            var values: BasicArrayList = dataMappingInterface.toVector()
            InventoryEntityFactory.getInstance().getInventoryEntityInstance().insert(values)
            var success: string = "Successfully Added Product"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add item to Inventory"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: InventoryRequestHelper): string {.discardable.} =
        try:
            var dataMappingInterface: TableMappingInterface = TableMappingInterface(JObject(this.getItemInterface()))
            var id: string = jCastString(dataMappingInterface.getKey())
            InventoryEntityFactory.getInstance().getInventoryEntityInstance().deleteWhere(this.basicItemData.ID, id)
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Successfully Removed the item with ")
            stringBuffer.append(this.basicItemData.ID)
            stringBuffer.append("=")
            stringBuffer.append(id)
            stringBuffer.append(" from to the Inventory table")
            var success: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.tagStrings.DO_START_TAG)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to remove item with from Inventory"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.tagStrings.DO_START_TAG, e)
            return error

method update*(this: InventoryRequestHelper): string {.discardable.} =
        try:
            this.delete()
            this.insert()
            var success: string = "Item Successfully Updated"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed To Update Item"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method getItemInterface*(this: InventoryRequestHelper): ItemInterface {.base, discardable.} =
        return this.itemInterface

when declared(newInventoryRequestHelperHook2):
    newInventoryRequestHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): ModifyTable = newInventoryRequestHelper(propertiesHashMap, pageContext)

