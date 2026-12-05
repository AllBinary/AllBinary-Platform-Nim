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
# package org.allbinary.data.tables.advertisement.areas

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/advertisement/area/AdvertisementAreaInterface as AdvertisementAreaInterfaceModule
export AdvertisementAreaInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    AdvertisementAreasEntityInterface* = ref object of BasicDataTableInterface

proc newAdvertisementAreasEntityInterface*(): AdvertisementAreasEntityInterface = AdvertisementAreasEntityInterface()



method get*(this: AdvertisementAreasEntityInterface, storeName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method get*(this: AdvertisementAreasEntityInterface, storeName: string, advertisementAreaName: string): AdvertisementAreaInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method delete*(this: AdvertisementAreasEntityInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method insert*(this: AdvertisementAreasEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: AdvertisementAreasEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

