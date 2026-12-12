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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule

type
    CategoryProperties* = ref object of CategoryPropertiesInterface
        logUtil*: LogUtil
        category*: string

proc newCategoryProperties*(name: string): CategoryProperties
proc newCategoryProperties*(node: Node): CategoryProperties
proc newCategoryProperties*(categoryPropertiesHashMap: HashMap): CategoryProperties
proc initCategoryProperties*(this: CategoryProperties, name: string)
proc initCategoryProperties*(this: CategoryProperties, node: Node)
proc initCategoryProperties*(this: CategoryProperties, categoryPropertiesHashMap: HashMap)
method isRealRoot*(this: CategoryProperties): bool {.discardable.}
method isRoot*(this: CategoryProperties): bool {.discardable.}
method getKey*(this: CategoryProperties): JObject {.discardable.}
method getValue*(this: CategoryProperties): string {.discardable.}
method getPath*(this: CategoryProperties, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.discardable.}
method getFileName*(this: CategoryProperties): string {.discardable.}
method getWebAppPath*(this: CategoryProperties): AbPath {.discardable.}
method setValue*(this: CategoryProperties, value: string)
method isValid*(this: CategoryProperties): bool {.base, discardable.}
method toHashMap*(this: CategoryProperties): HashMap {.discardable.}
method toVector*(this: CategoryProperties): BasicArrayList {.discardable.}
method toValidationInfoDoc*(this: CategoryProperties): Document {.base, discardable.}
method toValidationInfoNode*(this: CategoryProperties, document: Document): Node {.base, discardable.}
method validationInfo*(this: CategoryProperties): string {.base, discardable.}

var CategoryProperties_MAXDEPTHValue: int32
var CategoryProperties_MAXDEPTHSet = false
var CategoryProperties_MAXDEPTHFailed = false
proc MAXDEPTH*(t: typedesc[CategoryProperties]): int32 =
    if not CategoryProperties_MAXDEPTHSet:
        CategoryProperties_MAXDEPTHSet = true
        try:
            CategoryProperties_MAXDEPTHValue = 100
        except JException:
            CategoryProperties_MAXDEPTHFailed = true
            raise
    elif CategoryProperties_MAXDEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryProperties")
    CategoryProperties_MAXDEPTHValue

import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/business/category/CategoryUtil as CategoryUtilModule
export CategoryUtilModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryProperties(this: CategoryProperties) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCategoryProperties*(this: CategoryProperties, name: string) =
        this.initFieldsCategoryProperties()
        this.category = name

proc newCategoryProperties*(name: string): CategoryProperties =
    result = jnewNamed(CategoryProperties(), "org.allbinary.business.category.properties.CategoryProperties")
    initCategoryProperties(result, name)

proc initCategoryProperties*(this: CategoryProperties, node: Node) =
        this.initFieldsCategoryProperties()
        this.category = CategoryUtil.getNameFromNode(node)

proc newCategoryProperties*(node: Node): CategoryProperties =
    result = jnewNamed(CategoryProperties(), "org.allbinary.business.category.properties.CategoryProperties")
    initCategoryProperties(result, node)

proc initCategoryProperties*(this: CategoryProperties, categoryPropertiesHashMap: HashMap) =
        this.initFieldsCategoryProperties()
        this.category = jNewString(jCastString(categoryPropertiesHashMap.get(CategoryData.getInstance().NAME)))

proc newCategoryProperties*(categoryPropertiesHashMap: HashMap): CategoryProperties =
    result = jnewNamed(CategoryProperties(), "org.allbinary.business.category.properties.CategoryProperties")
    initCategoryProperties(result, categoryPropertiesHashMap)

method isRealRoot*(this: CategoryProperties): bool {.discardable.} =
        return false

method isRoot*(this: CategoryProperties): bool {.discardable.} =
        return false

method getKey*(this: CategoryProperties): JObject {.discardable.} =
        return JObject(JObject(this.getValue()))

method getValue*(this: CategoryProperties): string {.discardable.} =
        return this.category

method getPath*(this: CategoryProperties, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.discardable.} =
        let abPathData: AbPathData = AbPathData.getInstance()
        let pathStringBuffer: StringMaker = newStringMaker()
        let list: BasicArrayList = newBasicArrayListD()
        var nextParentCategoryInterface: CategoryInterface = categoryHierarchyInterface.getParent()
        if (not jSame(this, nextParentCategoryInterface.getProperties())):
            var depthIndex: int32 = 0
            while (not jIsNil(nextParentCategoryInterface)):
                if nextParentCategoryInterface.getProperties().isRealRoot():
                    break
                if nextParentCategoryInterface.getProperties().isRoot():
                    list.addAt(0, nextParentCategoryInterface.getPath().toString())
                    discard
                else:
                    pathStringBuffer.delete(0, pathStringBuffer.length())
                    list.addAt(0, pathStringBuffer.append(abPathData.SEPARATOR).append(nextParentCategoryInterface.getProperties().getValue()).toString())
                if (jSame(nextParentCategoryInterface, nextParentCategoryInterface.getHierarchy().getParent())):
                    break
                nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy().getParent()
                depthIndex = depthIndex +% 1
                if depthIndex > CategoryProperties.MAXDEPTH:
                    raise newJException("Exception", "Probably Major Error")
        pathStringBuffer.delete(0, pathStringBuffer.length())
        pathStringBuffer.append(abPathData.SEPARATOR).append(this.getValue())
        let size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                pathStringBuffer.append(jCastString(list.get(index)))
        pathStringBuffer.append(abPathData.SEPARATOR)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(jstr("path = ") & jstr(pathStringBuffer.toString()), this, "getPath")
        return newAbPath(pathStringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)

method getFileName*(this: CategoryProperties): string {.discardable.} =
        return jstr(jstr(this.getValue()) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr(CategoryData.getInstance().UNCRYPTED_EXTENSION)

method getWebAppPath*(this: CategoryProperties): AbPath {.discardable.} =
        raise newJException("Exception", "Not Root")

method setValue*(this: CategoryProperties, value: string) =
        this.category = value

method isValid*(this: CategoryProperties): bool {.base, discardable.} =
        var returnBoolean: bool = false
        if StringValidationUtil.getInstance().isValidRequired(this.category, 1, AbSqlData.MAXSTRING):
            returnBoolean = true
        return returnBoolean

method toHashMap*(this: CategoryProperties): HashMap {.discardable.} =
        var categoryHashMap: HashMap = StdUtil.getInstance().createHashMap()
        categoryHashMap.put(CategoryData.getInstance().NAME, this.category)
        return categoryHashMap

method toVector*(this: CategoryProperties): BasicArrayList {.discardable.} =
        var categoryVector: BasicArrayList = newBasicArrayListD()
        categoryVector.add(this.category)
        return categoryVector

method toValidationInfoDoc*(this: CategoryProperties): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: CategoryProperties, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: CategoryProperties): string {.base, discardable.} =
        return ""

