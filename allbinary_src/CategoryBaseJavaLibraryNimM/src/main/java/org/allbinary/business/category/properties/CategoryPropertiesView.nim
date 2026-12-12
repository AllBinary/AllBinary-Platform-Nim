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
# package org.allbinary.business.category.properties

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule

type
    CategoryPropertiesView* = ref object of DomNodeInterface
        categoryPropertiesInterface*: CategoryPropertiesInterface

proc newCategoryPropertiesView*(categoryPropertiesInterface: CategoryPropertiesInterface): CategoryPropertiesView
proc initCategoryPropertiesView*(this: CategoryPropertiesView, categoryPropertiesInterface: CategoryPropertiesInterface)
method toXmlNode*(this: CategoryPropertiesView, document: Document): Node {.discardable.}

import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/w3c/dom/Element as ElementModule
export ElementModule


# Java field initializers run after the base initializer
proc initFieldsCategoryPropertiesView(this: CategoryPropertiesView) =
    
    discard

proc initCategoryPropertiesView*(this: CategoryPropertiesView, categoryPropertiesInterface: CategoryPropertiesInterface) =
        this.initFieldsCategoryPropertiesView()
        this.categoryPropertiesInterface = categoryPropertiesInterface

proc newCategoryPropertiesView*(categoryPropertiesInterface: CategoryPropertiesInterface): CategoryPropertiesView =
    result = jnewNamed(CategoryPropertiesView(), "org.allbinary.business.category.properties.CategoryPropertiesView")
    initCategoryPropertiesView(result, categoryPropertiesInterface)

method toXmlNode*(this: CategoryPropertiesView, document: Document): Node {.discardable.} =
        var categoryNode: Node = document.createElement(CategoryData.getInstance().NAME)
        var newCategoryNode: Element = Element(JObject(categoryNode))
        newCategoryNode.setAttribute(CategoryData.getInstance().LABEL, this.categoryPropertiesInterface.getValue())
        return categoryNode

