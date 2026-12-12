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
import java/util/Arrays as ArraysModule
export ArraysModule
import org/allbinary/business/category/CategoryView as CategoryViewModule
export CategoryViewModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule

type
    StoreThemeCategoryView* = ref object of CategoryView

converter jAsDomNodeInterface*(value: StoreThemeCategoryView): DomNodeInterface = cast[DomNodeInterface](value)
proc newStoreThemeCategoryView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryView
proc initStoreThemeCategoryView*(this: StoreThemeCategoryView, categoryInterface: StoreThemeCategoryInterface)
method toXmlNode*(this: StoreThemeCategoryView, document: Document): Node {.discardable.}

import org/allbinary/logic/visual/theme/ThemeValidation as ThemeValidationModule
export ThemeValidationModule
import org/allbinary/business/category/store/theme/ThemeComparator as ThemeComparatorModule
export ThemeComparatorModule


proc initStoreThemeCategoryView*(this: StoreThemeCategoryView, categoryInterface: StoreThemeCategoryInterface) =
        initCategoryView(this, StoreThemeCategoryInterface(JObject(categoryInterface)))

proc newStoreThemeCategoryView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryView =
    result = jnewNamed(StoreThemeCategoryView(), "org.allbinary.business.category.store.theme.StoreThemeCategoryView")
    initStoreThemeCategoryView(result, categoryInterface)

method toXmlNode*(this: StoreThemeCategoryView, document: Document): Node {.discardable.} =
        let node: Node = procCall(CategoryView(this).toXmlNode(document))
        let storeThemeCategoryInterface: StoreThemeCategoryInterface = StoreThemeCategoryInterface(JObject(this.getCategoryInterface()))
        let themeValidationArray: JArray[ThemeValidation] = cast[JArray[ThemeValidation]](storeThemeCategoryInterface.getThemes().toArray())
        Arrays.sort(themeValidationArray, newThemeComparator())
        var size: int32 = themeValidationArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var themeValidation: ThemeValidation = ThemeValidation(JObject(themeValidationArray[index]))
                node.appendChild(themeValidation.toXmlNode(document))
        return node

when declared(newStoreThemeCategoryViewHook1):
    newStoreThemeCategoryViewHook1 = proc (categoryInterface: StoreThemeCategoryInterface): CategoryView = newStoreThemeCategoryView(categoryInterface)

