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
# package org.allbinary.data.tables.user.quoterequest

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/quoterequest/QuoteRequest as QuoteRequestModule
export QuoteRequestModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    QuoteRequestEntityInterface* = ref object of BasicDataTableInterface

proc newQuoteRequestEntityInterface*(): QuoteRequestEntityInterface = QuoteRequestEntityInterface()



method get*(this: QuoteRequestEntityInterface, userName: string, id: int32): QuoteRequest {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method getIds*(this: QuoteRequestEntityInterface, userName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getIds")

method deleteWhere*(this: QuoteRequestEntityInterface, key: string, value: string) {.base.} =
        raise newJException("AbstractMethodError", "deleteWhere")

method insert*(this: QuoteRequestEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: QuoteRequestEntityInterface, userName: string, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

