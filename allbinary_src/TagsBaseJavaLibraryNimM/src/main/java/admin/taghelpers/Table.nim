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
import admin/taghelpers/TableInterface as TableInterfaceModule
export TableInterfaceModule

type
    Table* = ref object of TableInterface
        commonStrings*: CommonStrings

proc newTable*(): Table
method drop*(this: Table): string {.discardable.}
method create*(this: Table): string {.discardable.}
method restore*(this: Table): string {.discardable.}
method backup*(this: Table): string {.discardable.}
method insert*(this: Table): string {.base, discardable.}
method delete*(this: Table): string {.base, discardable.}
method update*(this: Table): string {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsTable(this: Table) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initTable*(this: Table) =
    this.initFieldsTable()

proc newTable*(): Table =
    result = jnewNamed(Table(), "admin.taghelpers.Table")
    initTable(result)

method drop*(this: Table): string {.discardable.} =
        raise newJException("RuntimeException", "")

method create*(this: Table): string {.discardable.} =
        raise newJException("RuntimeException", "")

method restore*(this: Table): string {.discardable.} =
        raise newJException("RuntimeException", "")

method backup*(this: Table): string {.discardable.} =
        raise newJException("RuntimeException", "")

method insert*(this: Table): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

method delete*(this: Table): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

method update*(this: Table): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

