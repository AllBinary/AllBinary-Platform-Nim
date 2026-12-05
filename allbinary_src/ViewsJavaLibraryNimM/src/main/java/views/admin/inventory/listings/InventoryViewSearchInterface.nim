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
# package views.admin.inventory.listings

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InventoryViewSearchInterface* = ref object of JObject

proc newInventoryViewSearchInterface*(): InventoryViewSearchInterface = InventoryViewSearchInterface()



method searchSingleStaticPage*(this: InventoryViewSearchInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "searchSingleStaticPage")

method searchSingleDynamicPage*(this: InventoryViewSearchInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "searchSingleDynamicPage")

method search*(this: InventoryViewSearchInterface): JArray[string] {.base, discardable.} =
        raise newJException("AbstractMethodError", "search")

method getProduct*(this: InventoryViewSearchInterface, product: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProduct")

