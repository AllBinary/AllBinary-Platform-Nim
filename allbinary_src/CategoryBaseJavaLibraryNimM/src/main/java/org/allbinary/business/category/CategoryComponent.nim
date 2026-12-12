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
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/category/CategoryView as CategoryViewModule
export CategoryViewModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryComponent* = ref object of CategoryView
        NO_TYPE*: int32

converter jAsTransformInterface*(value: CategoryComponent): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: CategoryComponent): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: CategoryComponent): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newCategoryComponent*(categoryInterface: CategoryInterface): CategoryComponent
proc initCategoryComponent*(this: CategoryComponent, categoryInterface: CategoryInterface)
method getTypeId*(this: CategoryComponent): int32 {.base, discardable.}
method getTransformDocumentInterface*(this: CategoryComponent): TransformDocumentInterface {.base, discardable.}
method getTransformInfoInterface*(this: CategoryComponent): TransformInfoInterface {.base, discardable.}
method setTransformDocumentInterface*(this: CategoryComponent, viewDocumentInterface: TransformDocumentInterface) {.base.}
method toXmlDoc*(this: CategoryComponent): Document {.base, discardable.}
method view*(this: CategoryComponent): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule


# Java field initializers run after the base initializer
proc initFieldsCategoryComponent(this: CategoryComponent) =
    this.NO_TYPE = 0
    discard

proc initCategoryComponent*(this: CategoryComponent, categoryInterface: CategoryInterface) =
        initCategoryView(this, categoryInterface)
        this.initFieldsCategoryComponent()

proc newCategoryComponent*(categoryInterface: CategoryInterface): CategoryComponent =
    result = jnewNamed(CategoryComponent(), "org.allbinary.business.category.CategoryComponent")
    initCategoryComponent(result, categoryInterface)

method getTypeId*(this: CategoryComponent): int32 {.base, discardable.} =
        return this.NO_TYPE

method getTransformDocumentInterface*(this: CategoryComponent): TransformDocumentInterface {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: CategoryComponent): TransformInfoInterface {.base, discardable.} =
        return nil

method setTransformDocumentInterface*(this: CategoryComponent, viewDocumentInterface: TransformDocumentInterface) {.base.} =
        discard

method toXmlDoc*(this: CategoryComponent): Document {.base, discardable.} =
        var document: Document = DomDocumentHelper.create()
        document.appendChild(newCategoryView(this.getCategoryInterface()).toXmlNode(document))
        return document

method view*(this: CategoryComponent): string {.base, discardable.} =
        return ""

when declared(newCategoryComponentHook1):
    newCategoryComponentHook1 = proc (categoryInterface: CategoryInterface): CategoryView = newCategoryComponent(categoryInterface)

