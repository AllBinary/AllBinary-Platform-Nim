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
# package org.allbinary.data.tables.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoEntityInterface* = ref object of BasicDataTableInterface

proc newTransformInfoEntityInterface*(): TransformInfoEntityInterface = TransformInfoEntityInterface()



method get*(this: TransformInfoEntityInterface, name: string, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method getObjectConfigs*(this: TransformInfoEntityInterface, storeName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getObjectConfigs")

method getNames*(this: TransformInfoEntityInterface, storeName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNames")

method delete*(this: TransformInfoEntityInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method insert*(this: TransformInfoEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: TransformInfoEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

