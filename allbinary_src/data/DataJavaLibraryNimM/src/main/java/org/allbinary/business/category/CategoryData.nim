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

type
    CategoryData* = ref object of JObject
        PARENT*: string
        NAME*: string
        PATH*: string
        LABEL*: string
        VIEW*: string
        LEVEL*: string
        REQUEST*: string
        ROOTCATEGORY*: string
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newCategoryData*(): CategoryData
proc initCategoryData*(this: CategoryData)
proc getInstance*(t: typedesc[CategoryData]): CategoryData {.discardable.}

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var CategoryData_instanceValue: CategoryData
var CategoryData_instanceSet = false
var CategoryData_instanceFailed = false
proc instance*(t: typedesc[CategoryData]): CategoryData =
    if not CategoryData_instanceSet:
        CategoryData_instanceSet = true
        try:
            CategoryData_instanceValue = newCategoryData()
        except JException:
            CategoryData_instanceFailed = true
            raise
    elif CategoryData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryData")
    CategoryData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCategoryData(this: CategoryData) =
    this.PARENT = "CATEGORY_PARENT"
    this.NAME = "CATEGORY_NAME"
    this.PATH = "CATEGORY_PATH"
    this.LABEL = "CATEGORY_LABEL"
    this.VIEW = "CATEGORY_VIEW_CATEGORY"
    this.LEVEL = "CATEGORY_LEVEL"
    this.REQUEST = "request"
    this.ROOTCATEGORY = "Category"
    this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
    this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    discard

proc getInstance*(t: typedesc[CategoryData]): CategoryData {.discardable.} =
        return CategoryData.instance

proc initCategoryData*(this: CategoryData) =
        this.initFieldsCategoryData()
        discard

proc newCategoryData*(): CategoryData =
    result = jnewNamed(CategoryData(), "org.allbinary.business.category.CategoryData")
    initCategoryData(result)

when defined(jStaticCheck):
    proc jStaticCheckCategoryData() {.used.} =
        discard CategoryData.getInstance()
        discard CategoryData.instance


when defined(jClinits):
    proc jclinitCategoryData*() =
        discard CategoryData.instance


