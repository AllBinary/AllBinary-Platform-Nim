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
# package org.allbinary.business.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoriesView* = ref object of DomNodeInterface
        categoryInterface*: CategoryInterface

proc newCategoriesView*(categoryInterface: CategoryInterface): CategoriesView
proc initCategoriesView*(this: CategoriesView, categoryInterface: CategoryInterface)
method toXmlNode*(this: CategoriesView, document: Document): Node {.discardable.}

import org/allbinary/business/category/CategoryView as CategoryViewModule
export CategoryViewModule


# Java field initializers run after the base initializer
proc initFieldsCategoriesView(this: CategoriesView) =
    
    discard

proc initCategoriesView*(this: CategoriesView, categoryInterface: CategoryInterface) =
        this.initFieldsCategoriesView()
        this.categoryInterface = categoryInterface

proc newCategoriesView*(categoryInterface: CategoryInterface): CategoriesView =
    result = jnewNamed(CategoriesView(), "org.allbinary.business.category.CategoriesView")
    initCategoriesView(result, categoryInterface)

method toXmlNode*(this: CategoriesView, document: Document): Node {.discardable.} =
        var node: Node = newCategoryView(this.categoryInterface).toXmlNode(document)
        var childArray: JArray[JObject] = this.categoryInterface.getChildNodes().toArray()
        var size: int32 = childArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var childCategoryInterface: CategoryInterface = CategoryInterface(JObject(childArray[i]))
                var childCategoryNode: Node = newCategoriesView(childCategoryInterface).toXmlNode(document)
                node.appendChild(childCategoryNode)
        return node

