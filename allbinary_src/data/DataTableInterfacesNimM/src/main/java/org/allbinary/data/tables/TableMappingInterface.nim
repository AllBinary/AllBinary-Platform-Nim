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
# package org.allbinary.data.tables

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    TableMappingInterface* = ref object of JObject

proc newTableMappingInterface*(): TableMappingInterface = TableMappingInterface()



method getKey*(this: TableMappingInterface): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "getKey")

method toVector*(this: TableMappingInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "toVector")

method toHashMap*(this: TableMappingInterface): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "toHashMap")

