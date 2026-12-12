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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

type
    ItemFactoryUnused* = ref object of JObject

proc newItemFactoryUnused*(): ItemFactoryUnused
proc initItemFactoryUnused*(this: ItemFactoryUnused)
proc getInstance*(t: typedesc[ItemFactoryUnused], hashMap: HashMap): TableMappingInterface {.discardable.}
proc getInstance*(t: typedesc[ItemFactoryUnused], request: HttpServletRequest): TableMappingInterface {.discardable.}

import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/business/user/commerce/inventory/item/Item as ItemModule
export ItemModule


proc initItemFactoryUnused*(this: ItemFactoryUnused) =
        discard
        discard

proc newItemFactoryUnused*(): ItemFactoryUnused =
    result = jnewNamed(ItemFactoryUnused(), "org.allbinary.business.user.commerce.inventory.item.ItemFactoryUnused")
    initItemFactoryUnused(result)

proc getInstance*(t: typedesc[ItemFactoryUnused], hashMap: HashMap): TableMappingInterface {.discardable.} =
        return TableMappingInterface(JObject(newItem(hashMap)))

proc getInstance*(t: typedesc[ItemFactoryUnused], request: HttpServletRequest): TableMappingInterface {.discardable.} =
        return TableMappingInterface(JObject(newItem(newRequestParams(request).toHashMap())))

when defined(jStaticCheck):
    proc jStaticCheckItemFactoryUnused() {.used.} =
        discard ItemFactoryUnused.getInstance(default(HashMap))
        discard ItemFactoryUnused.getInstance(default(HttpServletRequest))


