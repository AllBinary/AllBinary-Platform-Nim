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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/Category as CategoryModule
export CategoryModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/logic/visual/theme/ThemeValidation as ThemeValidationModule
export ThemeValidationModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule

type
    StoreThemeCategory* = ref object of Category
        transformInfoInterface*: TransformInfoInterface
        themeVector*: BasicArrayList

converter jAsStoreThemeCategoryInterface*(value: StoreThemeCategory): StoreThemeCategoryInterface = cast[StoreThemeCategoryInterface](value)
converter jAsCategoryInterface*(value: StoreThemeCategory): CategoryInterface = cast[CategoryInterface](value)
converter jAsTableMappingInterface*(value: StoreThemeCategory): TableMappingInterface = cast[TableMappingInterface](value)
converter jAsValidationInterface*(value: StoreThemeCategory): ValidationInterface = cast[ValidationInterface](value)
converter jAsCompositeTransformInfoInterface*(value: StoreThemeCategory): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): StoreThemeCategory
proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): StoreThemeCategory
proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, node: Node, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): StoreThemeCategory
proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, node: Node, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): StoreThemeCategory
proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32)
proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface)
proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, node: Node, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32)
proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, node: Node, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface)
method getTransformInfoInterface*(this: StoreThemeCategory): TransformInfoInterface {.base, discardable.}
method addThemes*(this: StoreThemeCategory, node: Node) {.base.}
method addTheme*(this: StoreThemeCategory, themeValidation: ThemeValidation) {.base.}
method getThemes*(this: StoreThemeCategory): BasicArrayList {.base, discardable.}
method isValid*(this: StoreThemeCategory): bool {.discardable.}
method toHashMap*(this: StoreThemeCategory): HashMap {.discardable.}
method toVector*(this: StoreThemeCategory): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/visual/theme/ThemeData as ThemeDataModule
export ThemeDataModule
import org/allbinary/logic/visual/theme/ThemesData as ThemesDataModule
export ThemesDataModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule


# Java field initializers run after the base initializer
proc initFieldsStoreThemeCategory(this: StoreThemeCategory) =
    
    
    discard

proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32) =
        initCategory(this, categoryPropertiesFactoryInterface, level)
        this.initFieldsStoreThemeCategory()
        this.transformInfoInterface = transformInfoInterface
        this.themeVector = newBasicArrayListD()

proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): StoreThemeCategory =
    result = jnewNamed(StoreThemeCategory(), "org.allbinary.business.category.store.theme.StoreThemeCategory")
    initStoreThemeCategory(result, transformInfoInterface, categoryPropertiesFactoryInterface, level)

proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface) =
        initCategory(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        this.initFieldsStoreThemeCategory()
        this.transformInfoInterface = transformInfoInterface
        this.themeVector = newBasicArrayListD()

proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): StoreThemeCategory =
    result = jnewNamed(StoreThemeCategory(), "org.allbinary.business.category.store.theme.StoreThemeCategory")
    initStoreThemeCategory(result, transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)

proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, node: Node, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32) =
        initCategory(this, categoryPropertiesFactoryInterface, level)
        this.initFieldsStoreThemeCategory()
        this.transformInfoInterface = transformInfoInterface
        this.themeVector = newBasicArrayListD()
        this.addThemes(node)

proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, node: Node, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): StoreThemeCategory =
    result = jnewNamed(StoreThemeCategory(), "org.allbinary.business.category.store.theme.StoreThemeCategory")
    initStoreThemeCategory(result, transformInfoInterface, node, categoryPropertiesFactoryInterface, level)

proc initStoreThemeCategory*(this: StoreThemeCategory, transformInfoInterface: TransformInfoInterface, node: Node, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface) =
        initCategory(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        this.initFieldsStoreThemeCategory()
        this.transformInfoInterface = transformInfoInterface
        this.themeVector = newBasicArrayListD()
        this.addThemes(node)

proc newStoreThemeCategory*(transformInfoInterface: TransformInfoInterface, node: Node, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): StoreThemeCategory =
    result = jnewNamed(StoreThemeCategory(), "org.allbinary.business.category.store.theme.StoreThemeCategory")
    initStoreThemeCategory(result, transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)

method getTransformInfoInterface*(this: StoreThemeCategory): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method addThemes*(this: StoreThemeCategory, node: Node) {.base.} =
        var themesNode: Node = DomSearchHelper.getNode(ThemesData.getInstance().NAME, node.getChildNodes())
        var nodeList: NodeList = themesNode.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var themeNode: Node = nodeList.item(index)
                if themeNode.getNodeName().compareTo(ThemeData.getInstance().NAME) == 0:
                    this.themeVector.add(newThemeValidation(this, themeNode))

method addTheme*(this: StoreThemeCategory, themeValidation: ThemeValidation) {.base.} =
        this.themeVector.add(themeValidation)

method getThemes*(this: StoreThemeCategory): BasicArrayList {.base, discardable.} =
        return this.themeVector

method isValid*(this: StoreThemeCategory): bool {.discardable.} =
        if (not procCall(Category(this).isValid()).booleanValue()):
            return false
        return true

method toHashMap*(this: StoreThemeCategory): HashMap {.discardable.} =
        var categoryHashMap: HashMap = procCall(Category(this).toHashMap())
        categoryHashMap.put(ThemesData.getInstance().NAME, this.themeVector)
        return categoryHashMap

method toVector*(this: StoreThemeCategory): BasicArrayList {.discardable.} =
        var categoryVector: BasicArrayList = procCall(Category(this).toVector())
        return categoryVector

when declared(newStoreThemeCategoryHook3):
    newStoreThemeCategoryHook3 = proc (transformInfoInterface: TransformInfoInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): Category = newStoreThemeCategory(transformInfoInterface, categoryPropertiesFactoryInterface, level)

when declared(newStoreThemeCategoryHook4):
    newStoreThemeCategoryHook4 = proc (transformInfoInterface: TransformInfoInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category = newStoreThemeCategory(transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)

when declared(newStoreThemeCategoryHook4):
    newStoreThemeCategoryHook4 = proc (transformInfoInterface: TransformInfoInterface, node: Node, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): Category = newStoreThemeCategory(transformInfoInterface, node, categoryPropertiesFactoryInterface, level)

when declared(newStoreThemeCategoryHook5):
    newStoreThemeCategoryHook5 = proc (transformInfoInterface: TransformInfoInterface, node: Node, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category = newStoreThemeCategory(transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)

