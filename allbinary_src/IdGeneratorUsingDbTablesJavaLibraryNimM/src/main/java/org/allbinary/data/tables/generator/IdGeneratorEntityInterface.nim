#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    IdGeneratorEntityInterface* = ref object of BasicDataTableInterface

proc newIdGeneratorEntityInterface*(): IdGeneratorEntityInterface = IdGeneratorEntityInterface()



method get*(this: IdGeneratorEntityInterface, name: string): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method deleteWhere*(this: IdGeneratorEntityInterface, key: string, value: string) {.base.} =
        raise newJException("AbstractMethodError", "deleteWhere")

method insert*(this: IdGeneratorEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: IdGeneratorEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

