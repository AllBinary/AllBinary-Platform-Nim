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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    BasicOptionItemsTag* = ref object of TableTag
        propertiesHashMapOfBasicOptionItemsTag*: HashMap

proc newBasicOptionItemsTag*(): BasicOptionItemsTag
proc initBasicOptionItemsTag*(this: BasicOptionItemsTag)

import admin/taghelpers/BasicOptionItemsHelperFactory as BasicOptionItemsHelperFactoryModule
export BasicOptionItemsHelperFactoryModule
import admin/taghelpers/BasicOptionItemsRequestHelperFactory as BasicOptionItemsRequestHelperFactoryModule
export BasicOptionItemsRequestHelperFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasicOptionItemsTag(this: BasicOptionItemsTag) =
    
    discard

proc initBasicOptionItemsTag*(this: BasicOptionItemsTag) =
        initTableTag(this)
        this.initFieldsBasicOptionItemsTag()
        this.setTagHelperFactory(newBasicOptionItemsHelperFactory())
        this.setTagRequestHelperFactory(newBasicOptionItemsRequestHelperFactory())

proc newBasicOptionItemsTag*(): BasicOptionItemsTag =
    result = jnewNamed(BasicOptionItemsTag(), "admin.tags.BasicOptionItemsTag")
    initBasicOptionItemsTag(result)

when declared(newBasicOptionItemsTagHook0):
    newBasicOptionItemsTagHook0 = proc (): TableTag = newBasicOptionItemsTag()

