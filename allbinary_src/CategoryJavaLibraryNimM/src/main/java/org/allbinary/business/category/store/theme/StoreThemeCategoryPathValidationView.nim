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
# package org.allbinary.business.category.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryPathView as StoreThemeCategoryPathViewModule
export StoreThemeCategoryPathViewModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule

type
    StoreThemeCategoryPathValidationView* = ref object of StoreThemeCategoryPathView

converter jAsValidationInterface*(value: StoreThemeCategoryPathValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newStoreThemeCategoryPathValidationView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryPathValidationView
proc initStoreThemeCategoryPathValidationView*(this: StoreThemeCategoryPathValidationView, categoryInterface: StoreThemeCategoryInterface)
method isValid*(this: StoreThemeCategoryPathValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: StoreThemeCategoryPathValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: StoreThemeCategoryPathValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: StoreThemeCategoryPathValidationView): string {.base, discardable.}



proc initStoreThemeCategoryPathValidationView*(this: StoreThemeCategoryPathValidationView, categoryInterface: StoreThemeCategoryInterface) =
        initStoreThemeCategoryPathView(this, StoreThemeCategoryInterface(JObject(categoryInterface)))

proc newStoreThemeCategoryPathValidationView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryPathValidationView =
    result = jnewNamed(StoreThemeCategoryPathValidationView(), "org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView")
    initStoreThemeCategoryPathValidationView(result, categoryInterface)

method isValid*(this: StoreThemeCategoryPathValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: StoreThemeCategoryPathValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: StoreThemeCategoryPathValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: StoreThemeCategoryPathValidationView): string {.base, discardable.} =
        return "Error"

when declared(newStoreThemeCategoryPathValidationViewHook1):
    newStoreThemeCategoryPathValidationViewHook1 = proc (categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryPathView = newStoreThemeCategoryPathValidationView(categoryInterface)

