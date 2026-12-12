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
# package views.generic.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    InventoryColumnUtil* = ref object of JObject
        logUtil*: LogUtil
        basicItemData*: BasicItemData

proc newInventoryColumnUtil*(): InventoryColumnUtil
proc getInstance*(t: typedesc[InventoryColumnUtil]): InventoryColumnUtil {.discardable.}
method getColumnWhereLike*(this: InventoryColumnUtil, inventoryEntity: InventoryEntity, category: string, column: string): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule

var InventoryColumnUtil_instanceValue: InventoryColumnUtil
var InventoryColumnUtil_instanceSet = false
var InventoryColumnUtil_instanceFailed = false
proc instance*(t: typedesc[InventoryColumnUtil]): InventoryColumnUtil =
    if not InventoryColumnUtil_instanceSet:
        InventoryColumnUtil_instanceSet = true
        try:
            InventoryColumnUtil_instanceValue = newInventoryColumnUtil()
        except JException:
            InventoryColumnUtil_instanceFailed = true
            raise
    elif InventoryColumnUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryColumnUtil")
    InventoryColumnUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInventoryColumnUtil(this: InventoryColumnUtil) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    discard

proc initInventoryColumnUtil*(this: InventoryColumnUtil) =
    this.initFieldsInventoryColumnUtil()

proc newInventoryColumnUtil*(): InventoryColumnUtil =
    result = jnewNamed(InventoryColumnUtil(), "views.generic.inventory.InventoryColumnUtil")
    initInventoryColumnUtil(result)

proc getInstance*(t: typedesc[InventoryColumnUtil]): InventoryColumnUtil {.discardable.} =
        return InventoryColumnUtil.instance

method getColumnWhereLike*(this: InventoryColumnUtil, inventoryEntity: InventoryEntity, category: string, column: string): BasicArrayList {.base, discardable.} =
        this.logUtil.putF(jstr("Start Category: ") & jstr(category), this, "getKeywords")
        var keywords: BasicArrayList = newBasicArrayListD()
        var vectorOfHashMaps: BasicArrayList = inventoryEntity.getAllRows()
        var size: int32 = vectorOfHashMaps.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var hashMap: HashMap = HashMap(JObject(vectorOfHashMaps.get(index)))
                var categoryName: string = jCastString(hashMap.get(this.basicItemData.CATEGORY))
                if (not StringValidationUtil.getInstance().isEmpty(categoryName)) and jStartsWith(categoryName, category):
                    keywords.add(hashMap.get(column))
        return keywords

when defined(jStaticCheck):
    proc jStaticCheckInventoryColumnUtil() {.used.} =
        discard InventoryColumnUtil.getInstance()
        discard InventoryColumnUtil.instance


when defined(jClinits):
    proc jclinitInventoryColumnUtil*() =
        discard InventoryColumnUtil.instance


