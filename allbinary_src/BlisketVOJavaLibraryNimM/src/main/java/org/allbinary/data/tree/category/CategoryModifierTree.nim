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
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/data/tree/category/CategoryPrivateTree as CategoryPrivateTreeModule
export CategoryPrivateTreeModule
import org/allbinary/data/tree/category/CategoryModifierTreeInterface as CategoryModifierTreeInterfaceModule
export CategoryModifierTreeInterfaceModule

type
    CategoryModifierTree* = ref object of CategoryPrivateTree
        logUtilOfCategoryModifierTree*: LogUtil
        commonStrings*: CommonStrings
        directory*: Directory

converter jAsCategoryModifierTreeInterface*(value: CategoryModifierTree): CategoryModifierTreeInterface = cast[CategoryModifierTreeInterface](value)
proc newCategoryModifierTree*(categoryFactoryInterface: CategoryFactoryInterface): CategoryModifierTree
proc initCategoryModifierTree*(this: CategoryModifierTree, categoryFactoryInterface: CategoryFactoryInterface)
method insert*(this: CategoryModifierTree, parentCategoryInterface: CategoryInterface, newChildCategoryInterface: CategoryInterface) {.base.}
method delete*(this: CategoryModifierTree, parentCategoryInterface: CategoryInterface, existingChildCategoryInterface: CategoryInterface) {.base.}

import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryModifierTree(this: CategoryModifierTree) =
    this.logUtilOfCategoryModifierTree = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.directory = Directory.getInstance()
    discard

proc initCategoryModifierTree*(this: CategoryModifierTree, categoryFactoryInterface: CategoryFactoryInterface) =
        initCategoryPrivateTree(this, categoryFactoryInterface)
        this.initFieldsCategoryModifierTree()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtilOfCategoryModifierTree.putF(this.commonStrings.START, this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")

proc newCategoryModifierTree*(categoryFactoryInterface: CategoryFactoryInterface): CategoryModifierTree =
    result = jnewNamed(CategoryModifierTree(), "org.allbinary.data.tree.category.CategoryModifierTree")
    initCategoryModifierTree(result, categoryFactoryInterface)

method insert*(this: CategoryModifierTree, parentCategoryInterface: CategoryInterface, newChildCategoryInterface: CategoryInterface) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtilOfCategoryModifierTree.putF("Inserting", this, "insert()")
            if parentCategoryInterface.isValid().booleanValue():
                parentCategoryInterface.addChild(newChildCategoryInterface)
                var directoryToBeCreatedAbPath: AbPath = newAbPath(jstr(newChildCategoryInterface.getRootFilePath().toString()) & jstr(newChildCategoryInterface.getPath().toString()), StringUtil.getInstance().EMPTY_STRING)
                this.directory.create(directoryToBeCreatedAbPath)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                    this.logUtilOfCategoryModifierTree.putF("Saving", this, "insert()")
                this.save(parentCategoryInterface)
                this.save(newChildCategoryInterface)
                discard
            else:
                raise newJException("Exception", "Will Not Add Null Category")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryModifierTree.put(this.commonStrings.FAILURE, this, "insert", e)

method delete*(this: CategoryModifierTree, parentCategoryInterface: CategoryInterface, existingChildCategoryInterface: CategoryInterface) {.base.} =
        try:
            if parentCategoryInterface.isValid().booleanValue():
                parentCategoryInterface.addChild(existingChildCategoryInterface)
                var directoryToBeDeletedAbPath: AbPath = newAbPath(jstr(existingChildCategoryInterface.getRootFilePath().toString()) & jstr(existingChildCategoryInterface.getPath().toString()), StringUtil.getInstance().EMPTY_STRING)
                this.delete(existingChildCategoryInterface)
                parentCategoryInterface.removeChild(existingChildCategoryInterface)
                this.save(parentCategoryInterface)
                this.directory.remove(directoryToBeDeletedAbPath)
                discard
            else:
                raise newJException("Exception", "Will Not Add Null Category")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryModifierTree.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

when declared(newCategoryModifierTreeHook1):
    newCategoryModifierTreeHook1 = proc (categoryFactoryInterface: CategoryFactoryInterface): CategoryPrivateTree = newCategoryModifierTree(categoryFactoryInterface)

