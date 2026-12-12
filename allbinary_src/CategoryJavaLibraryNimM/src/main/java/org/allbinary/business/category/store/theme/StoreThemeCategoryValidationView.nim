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
import org/allbinary/business/category/store/theme/StoreThemeCategoryView as StoreThemeCategoryViewModule
export StoreThemeCategoryViewModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule

type
    StoreThemeCategoryValidationView* = ref object of StoreThemeCategoryView

converter jAsValidationInterface*(value: StoreThemeCategoryValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newStoreThemeCategoryValidationView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryValidationView
proc initStoreThemeCategoryValidationView*(this: StoreThemeCategoryValidationView, categoryInterface: StoreThemeCategoryInterface)
method isValid*(this: StoreThemeCategoryValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: StoreThemeCategoryValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: StoreThemeCategoryValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: StoreThemeCategoryValidationView): string {.base, discardable.}



proc initStoreThemeCategoryValidationView*(this: StoreThemeCategoryValidationView, categoryInterface: StoreThemeCategoryInterface) =
        initStoreThemeCategoryView(this, StoreThemeCategoryInterface(JObject(categoryInterface)))

proc newStoreThemeCategoryValidationView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryValidationView =
    result = jnewNamed(StoreThemeCategoryValidationView(), "org.allbinary.business.category.store.theme.StoreThemeCategoryValidationView")
    initStoreThemeCategoryValidationView(result, categoryInterface)

method isValid*(this: StoreThemeCategoryValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: StoreThemeCategoryValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: StoreThemeCategoryValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: StoreThemeCategoryValidationView): string {.base, discardable.} =
        return "Error"

when declared(newStoreThemeCategoryValidationViewHook1):
    newStoreThemeCategoryValidationViewHook1 = proc (categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryView = newStoreThemeCategoryValidationView(categoryInterface)

