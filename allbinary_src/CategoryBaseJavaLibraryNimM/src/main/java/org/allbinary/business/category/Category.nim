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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    Category* = ref object of CategoryInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        categoryHierarchyInterface*: CategoryHierarchyInterface
        categoryPropertiesInterface*: CategoryPropertiesInterface
        childCategoryVector*: BasicArrayList
        typeVector*: BasicArrayList
        PROPERTIES*: int32
        CATEGORY*: int32

proc newCategory*(categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category
proc newCategory*(categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): Category
proc newCategory*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category
proc initCategory*(this: Category, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface)
proc initCategory*(this: Category, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32)
proc initCategory*(this: Category, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface)
method getKey*(this: Category): JObject {.discardable.}
method getRootFilePath*(this: Category): AbPath {.discardable.}
method getFilePath*(this: Category): AbPath {.discardable.}
method getWebAppPath*(this: Category): AbPath {.discardable.}
method getPath*(this: Category): AbPath {.discardable.}
method addChildProperty*(this: Category, categoryPropertiesInterface: CategoryPropertiesInterface): bool {.discardable.}
method addChild*(this: Category, categoryInterface: CategoryInterface): bool {.discardable.}
method getChildNodes*(this: Category): BasicArrayList {.discardable.}
method removeChild*(this: Category, categoryInterface: CategoryInterface): bool {.discardable.}
method removal*(this: Category, removalVector: BasicArrayList) {.base.}
method removeDuplicateChild*(this: Category, categoryInterface: CategoryInterface): bool {.base, discardable.}
method isLeaf*(this: Category): bool {.discardable.}
method getProperties*(this: Category): CategoryPropertiesInterface {.discardable.}
method setProperties*(this: Category, categoryPropertiesInterface: CategoryPropertiesInterface)
method getHierarchy*(this: Category): CategoryHierarchyInterface {.discardable.}
method setHierarchy*(this: Category, categoryHierarchyInterface: CategoryHierarchyInterface)
method isValid*(this: Category): bool {.base, discardable.}
method toValidationInfoDoc*(this: Category): Document {.base, discardable.}
method toValidationInfoNode*(this: Category, document: Document): Node {.base, discardable.}
method validationInfo*(this: Category): string {.base, discardable.}
method toHashMap*(this: Category): HashMap {.discardable.}
method toVector*(this: Category): BasicArrayList {.discardable.}
method log*(this: Category)

var Category_NOT_ROOTValue: string
var Category_NOT_ROOTSet = false
var Category_NOT_ROOTFailed = false
proc NOT_ROOTPrivate*(t: typedesc[Category]): string =
    if not Category_NOT_ROOTSet:
        Category_NOT_ROOTSet = true
        try:
            Category_NOT_ROOTValue = "This is not the root so it has no file path."
        except JException:
            Category_NOT_ROOTFailed = true
            raise
    elif Category_NOT_ROOTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Category")
    Category_NOT_ROOTValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/category/hierarchy/CategoryHierarchy as CategoryHierarchyModule
export CategoryHierarchyModule
import org/allbinary/business/category/properties/root/RootCategoryPropertiesInterface as RootCategoryPropertiesInterfaceModule
export RootCategoryPropertiesInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategory(this: Category) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    this.childCategoryVector = newBasicArrayListD()
    this.typeVector = newBasicArrayListD()
    this.PROPERTIES = 1
    this.CATEGORY = 0
    discard

proc initCategory*(this: Category, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface) =
        this.initFieldsCategory()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Category(CategoryPropertiesFactoryInterface)")
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance()
        this.categoryHierarchyInterface = CategoryHierarchyInterface(JObject(newCategoryHierarchy(this, this)))
        this.log()

proc newCategory*(categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category =
    result = jnewNamed(Category(), "org.allbinary.business.category.Category")
    initCategory(result, categoryPropertiesFactoryInterface)

proc initCategory*(this: Category, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32) =
        this.initFieldsCategory()
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance()
        this.categoryHierarchyInterface = CategoryHierarchyInterface(JObject(newCategoryHierarchy(this, this, level)))
        this.log()

proc newCategory*(categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface, level: int32): Category =
    result = jnewNamed(Category(), "org.allbinary.business.category.Category")
    initCategory(result, categoryPropertiesFactoryInterface, level)

proc initCategory*(this: Category, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface) =
        this.initFieldsCategory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(categoryPropertiesFactoryInterface.getInstance()))
        this.categoryHierarchyInterface = CategoryHierarchyInterface(JObject(newCategoryHierarchy(rootCategoryInterface, parentCategoryInterface)))
        this.log()

proc newCategory*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface): Category =
    result = jnewNamed(Category(), "org.allbinary.business.category.Category")
    initCategory(result, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)

method getKey*(this: Category): JObject {.discardable.} =
        return this.categoryPropertiesInterface.getKey()

method getRootFilePath*(this: Category): AbPath {.discardable.} =
        var rootAbPath: AbPath = newAbPath(Category.NOT_ROOTPrivate, StringUtil.getInstance().EMPTY_STRING)
        var categoryInterface: CategoryInterface = this.categoryHierarchyInterface.getRoot()
        if categoryInterface.getProperties().isRoot():
            var rootCategoryPropertiesInterface: RootCategoryPropertiesInterface = RootCategoryPropertiesInterface(JObject(categoryInterface.getProperties()))
            rootAbPath = rootCategoryPropertiesInterface.getRootFilePath()
        return rootAbPath

method getFilePath*(this: Category): AbPath {.discardable.} =
        return newAbPath(jstr(this.getRootFilePath().toString()) & jstr(this.getProperties().getPath(this.getHierarchy()).toString()), this.getProperties().getFileName())

method getWebAppPath*(this: Category): AbPath {.discardable.} =
        var categoryInterface: CategoryInterface = this.categoryHierarchyInterface.getRoot()
        return categoryInterface.getProperties().getWebAppPath()

method getPath*(this: Category): AbPath {.discardable.} =
        return this.categoryPropertiesInterface.getPath(this.categoryHierarchyInterface)

method addChildProperty*(this: Category, categoryPropertiesInterface: CategoryPropertiesInterface): bool {.discardable.} =
        this.typeVector.add(this.PROPERTIES)
        return this.childCategoryVector.add(categoryPropertiesInterface)

method addChild*(this: Category, categoryInterface: CategoryInterface): bool {.discardable.} =
        this.removeDuplicateChild(categoryInterface)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF("adding", this, "addChild")
        var childCategoryHierarchyInterface: CategoryHierarchyInterface = categoryInterface.getHierarchy()
        childCategoryHierarchyInterface.setParent(this)
        childCategoryHierarchyInterface.setRoot(this.getHierarchy().getRoot())
        categoryInterface.setHierarchy(childCategoryHierarchyInterface)
        this.typeVector.add(this.CATEGORY)
        return this.childCategoryVector.add(categoryInterface)

method getChildNodes*(this: Category): BasicArrayList {.discardable.} =
        return this.childCategoryVector

method removeChild*(this: Category, categoryInterface: CategoryInterface): bool {.discardable.} =
        let removalVector: BasicArrayList = newBasicArrayListD()
        var bool_return: bool = false
        let size: int32 = this.childCategoryVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if this.CATEGORY == this.typeVector.get(index):
                    var anyType: JObject = this.childCategoryVector.get(index)
                    var currentCategoryInterface: CategoryInterface = CategoryInterface(JObject(anyType))
                    if currentCategoryInterface.getProperties().getValue().compareTo(categoryInterface.getProperties().getValue()) == 0:
                        removalVector.add(currentCategoryInterface)
                        bool_return = true
        this.removal(removalVector)
        return bool_return

method removal*(this: Category, removalVector: BasicArrayList) {.base.} =
        let removalSize: int32 = removalVector.size()
        block:
            var index: int32 = 0
            while index < removalSize:
                defer: index = index +% 1
                var anyType: JObject = removalVector.get(index)
                var objectIndex: int32 = this.childCategoryVector.indexOf(anyType)
                this.typeVector.remove(objectIndex)
                this.childCategoryVector.remove(objectIndex)

method removeDuplicateChild*(this: Category, categoryInterface: CategoryInterface): bool {.base, discardable.} =
        let removalVector: BasicArrayList = newBasicArrayListD()
        var bool_return: bool = false
        let size: int32 = this.childCategoryVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var anyType: JObject = this.childCategoryVector.get(index)
                if this.PROPERTIES == this.typeVector.get(index):
                    var categoryPropertiesInterface: CategoryPropertiesInterface = CategoryPropertiesInterface(JObject(anyType))
                    if categoryInterface.getProperties().getValue().compareTo(categoryPropertiesInterface.getValue()) == 0:
                        removalVector.add(categoryPropertiesInterface)
                        bool_return = true
                        break
                elif this.CATEGORY == this.typeVector.get(index):
                    var existingCategoryInterface: CategoryInterface = CategoryInterface(JObject(anyType))
                    var categoryPropertiesInterface: CategoryPropertiesInterface = existingCategoryInterface.getProperties()
                    if categoryInterface.getProperties().getValue().compareTo(categoryPropertiesInterface.getValue()) == 0:
                        removalVector.add(existingCategoryInterface)
                        bool_return = true
                        break
        this.removal(removalVector)
        return bool_return

method isLeaf*(this: Category): bool {.discardable.} =
        if (jIsNil(this.childCategoryVector)):
            raise newJException("Exception", "Category Error")
        if this.childCategoryVector.size() == 0:
            return true
        else:
            return false

method getProperties*(this: Category): CategoryPropertiesInterface {.discardable.} =
        return this.categoryPropertiesInterface

method setProperties*(this: Category, categoryPropertiesInterface: CategoryPropertiesInterface) =
        this.categoryPropertiesInterface = categoryPropertiesInterface

method getHierarchy*(this: Category): CategoryHierarchyInterface {.discardable.} =
        return this.categoryHierarchyInterface

method setHierarchy*(this: Category, categoryHierarchyInterface: CategoryHierarchyInterface) =
        this.categoryHierarchyInterface = categoryHierarchyInterface

method isValid*(this: Category): bool {.base, discardable.} =
        if (not this.categoryPropertiesInterface.isValid().booleanValue()):
            return false
        let size: int32 = this.childCategoryVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var anyType: JObject = this.childCategoryVector.get(index)
                if this.PROPERTIES == this.typeVector.get(index):
                    var categoryPropertiesInterface: CategoryPropertiesInterface = CategoryPropertiesInterface(JObject(anyType))
                    if (not categoryPropertiesInterface.isValid().booleanValue()):
                        return false
                elif this.CATEGORY == this.typeVector.get(index):
                    var categoryInterface: CategoryInterface = CategoryInterface(JObject(anyType))
                    if (not categoryInterface.isValid().booleanValue()):
                        return false
        return true

method toValidationInfoDoc*(this: Category): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: Category, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: Category): string {.base, discardable.} =
        return ""

method toHashMap*(this: Category): HashMap {.discardable.} =
        var categoryHashMap: HashMap = this.categoryPropertiesInterface.toHashMap()
        return categoryHashMap

method toVector*(this: Category): BasicArrayList {.discardable.} =
        var categoryVector: BasicArrayList = this.categoryPropertiesInterface.toVector()
        categoryVector.add(this.childCategoryVector)
        return categoryVector

method log*(this: Category) =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Category Name: ")
            stringBuffer.append(this.categoryPropertiesInterface.getValue())
            stringBuffer.append("\nPath = ")
            stringBuffer.append(this.getPath().toString())
            stringBuffer.append("\nFile Path: ")
            stringBuffer.append(this.getFilePath().toString())
            this.logUtil.putF(stringBuffer.toString(), this, "log()")

