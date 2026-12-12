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
    StoreThemeCategoryPathView* = ref object of CategoryView

converter jAsDomNodeInterface*(value: StoreThemeCategoryPathView): DomNodeInterface = cast[DomNodeInterface](value)
proc newStoreThemeCategoryPathView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryPathView
proc initStoreThemeCategoryPathView*(this: StoreThemeCategoryPathView, categoryInterface: StoreThemeCategoryInterface)
method toXmlNode*(this: StoreThemeCategoryPathView, document: Document): Node {.discardable.}

import org/allbinary/logic/visual/theme/ThemeInterface as ThemeInterfaceModule
export ThemeInterfaceModule
import org/allbinary/logic/visual/theme/ThemePropertiesView as ThemePropertiesViewModule
export ThemePropertiesViewModule
import org/allbinary/logic/visual/theme/ThemeValidation as ThemeValidationModule
export ThemeValidationModule


proc initStoreThemeCategoryPathView*(this: StoreThemeCategoryPathView, categoryInterface: StoreThemeCategoryInterface) =
        initCategoryView(this, StoreThemeCategoryInterface(JObject(categoryInterface)))

proc newStoreThemeCategoryPathView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoryPathView =
    result = jnewNamed(StoreThemeCategoryPathView(), "org.allbinary.business.category.store.theme.StoreThemeCategoryPathView")
    initStoreThemeCategoryPathView(result, categoryInterface)

method toXmlNode*(this: StoreThemeCategoryPathView, document: Document): Node {.discardable.} =
        var node: Node = procCall(CategoryView(this).toXmlNode(document))
        var storeThemeCategoryInterface: StoreThemeCategoryInterface = StoreThemeCategoryInterface(JObject(this.getCategoryInterface()))
        var themeArray: JArray[JObject] = storeThemeCategoryInterface.getThemes().toArray()
        var size: int32 = themeArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var themeValidation: ThemeValidation = ThemeValidation(JObject(themeArray[i]))
                var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(newThemePropertiesView(ThemeInterface(JObject(themeValidation)))))
                node.appendChild(domNodeInterface.toXmlNode(document))
        return node

when declared(newStoreThemeCategoryPathViewHook1):
    newStoreThemeCategoryPathViewHook1 = proc (categoryInterface: StoreThemeCategoryInterface): CategoryView = newStoreThemeCategoryPathView(categoryInterface)

