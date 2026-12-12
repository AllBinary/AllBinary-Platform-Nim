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
# package views.generic.inventory

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InventorySearchLoopInfo* = ref object of JObject
        lastPage*: int32
        currentPage*: int32
        numberOfResultsOnCurrentPage*: int32
        numberOfResults*: int32
        CURRENT*: string
        NUM*: string
        LAST*: string

proc newInventorySearchLoopInfo*(): InventorySearchLoopInfo
method toString*(this: InventorySearchLoopInfo): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsInventorySearchLoopInfo(this: InventorySearchLoopInfo) =
    this.lastPage = -1
    this.currentPage = -1
    this.numberOfResultsOnCurrentPage = 0
    this.numberOfResults = 0
    this.CURRENT = "current: "
    this.NUM = " num: "
    this.LAST = " last: "
    discard

proc initInventorySearchLoopInfo*(this: InventorySearchLoopInfo) =
    this.initFieldsInventorySearchLoopInfo()

proc newInventorySearchLoopInfo*(): InventorySearchLoopInfo =
    result = jnewNamed(InventorySearchLoopInfo(), "views.generic.inventory.InventorySearchLoopInfo")
    initInventorySearchLoopInfo(result)

method toString*(this: InventorySearchLoopInfo): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.CURRENT)
        stringBuffer.appendint(this.currentPage)
        stringBuffer.append(this.NUM)
        stringBuffer.appendint(this.numberOfResults)
        stringBuffer.append(this.LAST)
        stringBuffer.appendint(this.lastPage)
        return stringBuffer.toString()

