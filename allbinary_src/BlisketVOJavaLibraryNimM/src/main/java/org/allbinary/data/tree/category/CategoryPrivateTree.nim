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

type
    CategoryPrivateTree* = ref object of JObject
        logUtil*: LogUtil
        categoryFactoryInterface*: CategoryFactoryInterface

proc newCategoryPrivateTree*(categoryFactoryInterface: CategoryFactoryInterface): CategoryPrivateTree
proc initCategoryPrivateTree*(this: CategoryPrivateTree, categoryFactoryInterface: CategoryFactoryInterface)
method save*(this: CategoryPrivateTree, categoryInterface: CategoryInterface) {.base.}
method delete*(this: CategoryPrivateTree, categoryInterface: CategoryInterface) {.base.}

import org/allbinary/business/category/CategoryComponent as CategoryComponentModule
export CategoryComponentModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/logic/control/crypt/file/CryptFileWriter as CryptFileWriterModule
export CryptFileWriterModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryPrivateTree(this: CategoryPrivateTree) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCategoryPrivateTree*(this: CategoryPrivateTree, categoryFactoryInterface: CategoryFactoryInterface) =
        this.initFieldsCategoryPrivateTree()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.START, this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")
        this.categoryFactoryInterface = categoryFactoryInterface

proc newCategoryPrivateTree*(categoryFactoryInterface: CategoryFactoryInterface): CategoryPrivateTree =
    result = jnewNamed(CategoryPrivateTree(), "org.allbinary.data.tree.category.CategoryPrivateTree")
    initCategoryPrivateTree(result, categoryFactoryInterface)

method save*(this: CategoryPrivateTree, categoryInterface: CategoryInterface) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtil.putF(jstr("Saving Category File: ") & jstr(categoryInterface.getFilePath()), this, "save()")
        var document: Document = newCategoryComponent(categoryInterface).toXmlDoc()
        var cryptFileWriter: CryptFileWriter = newCryptFileWriter(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
        cryptFileWriter.write(categoryInterface.getFilePath(), document)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtil.putF("end", this, "save()")

method delete*(this: CategoryPrivateTree, categoryInterface: CategoryInterface) {.base.} =
        if categoryInterface.isLeaf():
            var categoryFile: AbFile = AbFile.createAbFileFromAbPath(categoryInterface.getFilePath())
            if categoryFile.delete():
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtil.putF(jstr("Removed: ") & jstr(categoryInterface.getFilePath()), this, "delete(CategoryInterface)")
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.putF("Not a leaf unable to remove", this, "delete(CategoryInterface)")

