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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        categoryInterface*: CategoryInterface

proc newCategoryView*(categoryInterface: CategoryInterface): CategoryView
proc initCategoryView*(this: CategoryView, categoryInterface: CategoryInterface)
method getCategoryInterface*(this: CategoryView): CategoryInterface {.base, discardable.}
method toXmlNode*(this: CategoryView, document: Document): Node {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesView as CategoryPropertiesViewModule
export CategoryPropertiesViewModule
import org/allbinary/logic/java/anyType/InterfaceUtil as InterfaceUtilModule
export InterfaceUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule


# Java field initializers run after the base initializer
proc initFieldsCategoryView(this: CategoryView) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCategoryView*(this: CategoryView, categoryInterface: CategoryInterface) =
        this.initFieldsCategoryView()
        this.categoryInterface = categoryInterface

proc newCategoryView*(categoryInterface: CategoryInterface): CategoryView =
    result = jnewNamed(CategoryView(), "org.allbinary.business.category.CategoryView")
    initCategoryView(result, categoryInterface)

method getCategoryInterface*(this: CategoryView): CategoryInterface {.base, discardable.} =
        return this.categoryInterface

method toXmlNode*(this: CategoryView, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(CategoryData.getInstance().NAME)
        var childCategoryVector: BasicArrayList = this.categoryInterface.getChildNodes()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(jstr("Number Of Children: ") & jstr(childCategoryVector.size()), this, "toXmlNode")
        var size: int32 = childCategoryVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var anyType: JObject = childCategoryVector.get(i)
                var categoryPropertiesInterface: CategoryPropertiesInterface = nil
                if InterfaceUtil.isImplemented("CategoryPropertiesInterface", anyType):
                    categoryPropertiesInterface = CategoryPropertiesInterface(JObject(anyType))
                    discard
                elif InterfaceUtil.isImplemented("CategoryInterface", anyType):
                    var categoryInterface: CategoryInterface = CategoryInterface(JObject(anyType))
                    categoryPropertiesInterface = categoryInterface.getProperties()
                    discard
                else:
                    var isImpl: string = InterfaceUtil.viewAll(jClassName(anyType), CommonSeps.getInstance().NEW_LINE)
                    raise newJException("Exception", jstr(jstr("CategoryView found unknown object.\n") & jstr("Show Testing:")) & jstr(isImpl))
                var childCategoryNode: Node = newCategoryPropertiesView(categoryPropertiesInterface).toXmlNode(document)
                node.appendChild(childCategoryNode)
        return node

