#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import tags/TagStrings as TagStringsModule
export TagStringsModule
import admin/taghelpers/ModifyTableInterface as ModifyTableInterfaceModule
export ModifyTableInterfaceModule

type
    ModifyTable* = ref object of ModifyTableInterface
        commonStrings*: CommonStrings
        tagStrings*: TagStrings

proc newModifyTable*(): ModifyTable
method insert*(this: ModifyTable): string {.discardable.}
method delete*(this: ModifyTable): string {.discardable.}
method update*(this: ModifyTable): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsModifyTable(this: ModifyTable) =
    this.commonStrings = CommonStrings.getInstance()
    this.tagStrings = TagStrings.getInstance()
    discard

proc initModifyTable*(this: ModifyTable) =
    this.initFieldsModifyTable()

proc newModifyTable*(): ModifyTable =
    result = jnewNamed(ModifyTable(), "admin.taghelpers.ModifyTable")
    initModifyTable(result)

method insert*(this: ModifyTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

method delete*(this: ModifyTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

method update*(this: ModifyTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

