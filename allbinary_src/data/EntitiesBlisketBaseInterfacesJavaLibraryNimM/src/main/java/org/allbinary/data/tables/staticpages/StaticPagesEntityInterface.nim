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
# package org.allbinary.data.tables.staticpages

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    StaticPagesEntityInterface* = ref object of BasicDataTableInterface

proc newStaticPagesEntityInterface*(): StaticPagesEntityInterface = StaticPagesEntityInterface()



method getFile*(this: StaticPagesEntityInterface, store: string, keywords: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFile")

method delete*(this: StaticPagesEntityInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "delete")

method insert*(this: StaticPagesEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: StaticPagesEntityInterface, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

