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
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/generic/inventory/InventorySearch as InventorySearchModule
export InventorySearchModule

type
    AutoSearchValidationInventoryView* = ref object of InventorySearch

proc newAutoSearchValidationInventoryView*(searchRequest: SearchRequest): AutoSearchValidationInventoryView
proc initAutoSearchValidationInventoryView*(this: AutoSearchValidationInventoryView, searchRequest: SearchRequest)
method isValid*(this: AutoSearchValidationInventoryView): bool {.base, discardable.}
method toValidationInfoDoc*(this: AutoSearchValidationInventoryView): Document {.base, discardable.}
method toValidationInfoNode*(this: AutoSearchValidationInventoryView, document: Document): Node {.base, discardable.}
method validationInfo*(this: AutoSearchValidationInventoryView): string {.base, discardable.}



proc initAutoSearchValidationInventoryView*(this: AutoSearchValidationInventoryView, searchRequest: SearchRequest) =
        initInventorySearch(this, searchRequest)

proc newAutoSearchValidationInventoryView*(searchRequest: SearchRequest): AutoSearchValidationInventoryView =
    result = jnewNamed(AutoSearchValidationInventoryView(), "views.generic.inventory.AutoSearchValidationInventoryView")
    initAutoSearchValidationInventoryView(result, searchRequest)

method isValid*(this: AutoSearchValidationInventoryView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: AutoSearchValidationInventoryView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AutoSearchValidationInventoryView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: AutoSearchValidationInventoryView): string {.base, discardable.} =
        return ""

when declared(newAutoSearchValidationInventoryViewHook1):
    newAutoSearchValidationInventoryViewHook1 = proc (searchRequest: SearchRequest): InventorySearch = newAutoSearchValidationInventoryView(searchRequest)

