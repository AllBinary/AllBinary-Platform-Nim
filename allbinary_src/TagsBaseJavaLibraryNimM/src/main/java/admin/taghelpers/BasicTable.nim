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
import admin/taghelpers/BasicTableInterface as BasicTableInterfaceModule
export BasicTableInterfaceModule

type
    BasicTable* = ref object of BasicTableInterface
        commonStrings*: CommonStrings

proc newBasicTable*(): BasicTable
method drop*(this: BasicTable): string {.discardable.}
method create*(this: BasicTable): string {.discardable.}
method restore*(this: BasicTable): string {.discardable.}
method backup*(this: BasicTable): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsBasicTable(this: BasicTable) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initBasicTable*(this: BasicTable) =
    this.initFieldsBasicTable()

proc newBasicTable*(): BasicTable =
    result = jnewNamed(BasicTable(), "admin.taghelpers.BasicTable")
    initBasicTable(result)

method drop*(this: BasicTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

method create*(this: BasicTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

method restore*(this: BasicTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

method backup*(this: BasicTable): string {.discardable.} =
        raise newJException("RuntimeException", "")

