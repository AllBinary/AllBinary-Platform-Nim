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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule

type
    StoreThemeCategoriesView* = ref object of DomNodeInterface
        categoryInterface*: StoreThemeCategoryInterface

proc newStoreThemeCategoriesView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoriesView
proc initStoreThemeCategoriesView*(this: StoreThemeCategoriesView, categoryInterface: StoreThemeCategoryInterface)
method toXmlNode*(this: StoreThemeCategoriesView, document: Document): Node {.discardable.}

import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryView as StoreThemeCategoryViewModule
export StoreThemeCategoryViewModule


# Java field initializers run after the base initializer
proc initFieldsStoreThemeCategoriesView(this: StoreThemeCategoriesView) =
    
    discard

proc initStoreThemeCategoriesView*(this: StoreThemeCategoriesView, categoryInterface: StoreThemeCategoryInterface) =
        this.initFieldsStoreThemeCategoriesView()
        this.categoryInterface = categoryInterface

proc newStoreThemeCategoriesView*(categoryInterface: StoreThemeCategoryInterface): StoreThemeCategoriesView =
    result = jnewNamed(StoreThemeCategoriesView(), "org.allbinary.business.category.store.theme.StoreThemeCategoriesView")
    initStoreThemeCategoriesView(result, categoryInterface)

method toXmlNode*(this: StoreThemeCategoriesView, document: Document): Node {.discardable.} =
        var node: Node = newStoreThemeCategoryView(this.categoryInterface).toXmlNode(document)
        var childArray: JArray[JObject] = this.categoryInterface.getChildNodes().toArray()
        var size: int32 = childArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var childCategoryInterface: CategoryInterface = CategoryInterface(JObject(childArray[i]))
                var childCategoryNode: Node = newStoreThemeCategoriesView(StoreThemeCategoryInterface(JObject(childCategoryInterface))).toXmlNode(document)
                node.appendChild(childCategoryNode)
        return node

