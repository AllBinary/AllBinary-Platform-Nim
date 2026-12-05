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

type
    BasicTableInterface* = ref object of JObject

proc newBasicTableInterface*(): BasicTableInterface = BasicTableInterface()



method drop*(this: BasicTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "drop")

method create*(this: BasicTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "create")

method restore*(this: BasicTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "restore")

method backup*(this: BasicTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "backup")

