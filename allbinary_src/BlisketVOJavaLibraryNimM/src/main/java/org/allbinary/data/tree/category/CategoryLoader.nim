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
# package org.allbinary.data.tree.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/data/tree/category/CategoryModifierTree as CategoryModifierTreeModule
export CategoryModifierTreeModule
import org/allbinary/data/tree/category/CategoryLoaderInterface as CategoryLoaderInterfaceModule
export CategoryLoaderInterfaceModule

type
    CategoryLoader* = ref object of CategoryModifierTree
        logUtilOfCategoryLoader*: LogUtil

converter jAsCategoryLoaderInterface*(value: CategoryLoader): CategoryLoaderInterface = cast[CategoryLoaderInterface](value)
converter jAsCategoryModifierTreeInterface*(value: CategoryLoader): CategoryModifierTreeInterface = cast[CategoryModifierTreeInterface](value)
proc newCategoryLoader*(categoryFactoryInterface: CategoryFactoryInterface): CategoryLoader
proc initCategoryLoader*(this: CategoryLoader, categoryFactoryInterface: CategoryFactoryInterface)
method getDoc*(this: CategoryLoader, categoryInterface: CategoryInterface): Document {.base, discardable.}
method get*(this: CategoryLoader, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.}
method get*(this: CategoryLoader, document: Document): CategoryInterface {.base, discardable.}
method getAll*(this: CategoryLoader, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.}
method getAll*(this: CategoryLoader, document: Document): CategoryInterface {.base, discardable.}
method getAll*(this: CategoryLoader, parentCategoryInterface: CategoryInterface, categoryNodeList: NodeList): CategoryInterface {.base, discardable.}
method addProperties*(this: CategoryLoader, loadedCategoryInterface: CategoryInterface, categoryNodeList: NodeList): CategoryInterface {.base, discardable.}

import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/category/properties/CategoryProperties as CategoryPropertiesModule
export CategoryPropertiesModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryLoader(this: CategoryLoader) =
    this.logUtilOfCategoryLoader = LogUtil.getInstance()
    discard

proc initCategoryLoader*(this: CategoryLoader, categoryFactoryInterface: CategoryFactoryInterface) =
        initCategoryModifierTree(this, categoryFactoryInterface)
        this.initFieldsCategoryLoader()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtilOfCategoryLoader.putF(this.commonStrings.START, this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")

proc newCategoryLoader*(categoryFactoryInterface: CategoryFactoryInterface): CategoryLoader =
    result = jnewNamed(CategoryLoader(), "org.allbinary.data.tree.category.CategoryLoader")
    initCategoryLoader(result, categoryFactoryInterface)

method getDoc*(this: CategoryLoader, categoryInterface: CategoryInterface): Document {.base, discardable.} =
        try:
            if (not jIsNil(categoryInterface.getProperties().getPath(categoryInterface.getHierarchy()))):
                if categoryInterface.getHierarchy().getLevel() == 1:
                    var rootAbFile: AbFile = AbFile.createAbFileFromAbPath(categoryInterface.getRootFilePath())
                    if (not rootAbFile.isDirectory()):
                        rootAbFile.mkdirs()
                        if (not rootAbFile.isDirectory()):
                            raise newJException("Exception", "Could Not Create Directory")
                        this.save(categoryInterface)
                var fileAbPath: AbPath = categoryInterface.getFilePath()
                var cryptFileReader: CryptFileReader = newCryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
                var document: Document = DomDocumentHelper.create(cryptFileReader.get(fileAbPath))
                return document
            else:
                raise newJException("Exception", "Null Category")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                try:
                    categoryInterface.log()
                except CatchableError as jcaught:
                    let e2 = jToException(jcaught)
                    this.logUtilOfCategoryLoader.put("Could Not Log Category", this, "getDoc", e)
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, "getDoc", e)
            return nil

method get*(this: CategoryLoader, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.} =
        try:
            var document: Document = this.getDoc(categoryInterface)
            var categoryNode: Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes())
            return this.addProperties(categoryInterface, categoryNode.getChildNodes())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method get*(this: CategoryLoader, document: Document): CategoryInterface {.base, discardable.} =
        try:
            var categoryNode: Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes())
            var loadedCategoryInterface: CategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode)
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method getAll*(this: CategoryLoader, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.} =
        try:
            var document: Document = this.getDoc(categoryInterface)
            return this.getAll(document)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method getAll*(this: CategoryLoader, document: Document): CategoryInterface {.base, discardable.} =
        try:
            var categoryNode: Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes())
            var loadedCategoryInterface: CategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode)
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method getAll*(this: CategoryLoader, parentCategoryInterface: CategoryInterface, categoryNodeList: NodeList): CategoryInterface {.base, discardable.} =
        try:
            if (not jIsNil(categoryNodeList)):
                block:
                    var index: int32 = 0
                    while index < categoryNodeList.getLength():
                        defer: index = index +% 1
                        var categoryNode: Node = categoryNodeList.item(index)
                        if (not jIsNil(categoryNode)) and categoryNode.getNodeName().compareTo(CategoryData.getInstance().NAME) == 0:
                            var categoryInterface: CategoryInterface = CategoryInterface(JObject(this.categoryFactoryInterface.getInstance(parentCategoryInterface.getHierarchy().getRoot(), parentCategoryInterface, categoryNode)))
                            parentCategoryInterface.addChild(categoryInterface)
            return parentCategoryInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method addProperties*(this: CategoryLoader, loadedCategoryInterface: CategoryInterface, categoryNodeList: NodeList): CategoryInterface {.base, discardable.} =
        try:
            if (not jIsNil(categoryNodeList)):
                block:
                    var index: int32 = 0
                    while index < categoryNodeList.getLength():
                        defer: index = index +% 1
                        var categoryNode: Node = categoryNodeList.item(index)
                        if (not jIsNil(categoryNode)) and categoryNode.getNodeName().compareTo(CategoryData.getInstance().NAME) == 0:
                            var categoryPropertiesInterface: CategoryPropertiesInterface = CategoryPropertiesInterface(JObject(newCategoryProperties(categoryNode)))
                            loadedCategoryInterface.addChildProperty(categoryPropertiesInterface)
            return loadedCategoryInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

when declared(newCategoryLoaderHook1):
    newCategoryLoaderHook1 = proc (categoryFactoryInterface: CategoryFactoryInterface): CategoryModifierTree = newCategoryLoader(categoryFactoryInterface)

