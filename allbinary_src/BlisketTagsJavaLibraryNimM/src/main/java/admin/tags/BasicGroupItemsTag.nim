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
    BasicGroupItemsTag* = ref object of TableTag
        propertiesHashMapOfBasicGroupItemsTag*: HashMap

proc newBasicGroupItemsTag*(): BasicGroupItemsTag
proc initBasicGroupItemsTag*(this: BasicGroupItemsTag)

import admin/taghelpers/BasicGroupItemsHelperFactory as BasicGroupItemsHelperFactoryModule
export BasicGroupItemsHelperFactoryModule
import admin/taghelpers/BasicGroupItemsRequestHelperFactory as BasicGroupItemsRequestHelperFactoryModule
export BasicGroupItemsRequestHelperFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBasicGroupItemsTag(this: BasicGroupItemsTag) =
    
    discard

proc initBasicGroupItemsTag*(this: BasicGroupItemsTag) =
        initTableTag(this)
        this.initFieldsBasicGroupItemsTag()
        this.setTagHelperFactory(newBasicGroupItemsHelperFactory())
        this.setTagRequestHelperFactory(newBasicGroupItemsRequestHelperFactory())

proc newBasicGroupItemsTag*(): BasicGroupItemsTag =
    result = jnewNamed(BasicGroupItemsTag(), "admin.tags.BasicGroupItemsTag")
    initBasicGroupItemsTag(result)

when declared(newBasicGroupItemsTagHook0):
    newBasicGroupItemsTagHook0 = proc (): TableTag = newBasicGroupItemsTag()

