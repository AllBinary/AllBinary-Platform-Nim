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
    ModifyTableInterface* = ref object of JObject

proc newModifyTableInterface*(): ModifyTableInterface = ModifyTableInterface()



method insert*(this: ModifyTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "insert")

method delete*(this: ModifyTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "delete")

method update*(this: ModifyTableInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "update")

