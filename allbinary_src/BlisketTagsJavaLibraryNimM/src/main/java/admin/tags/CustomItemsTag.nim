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
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    CustomItemsTag* = ref object of TableTag

proc newCustomItemsTag*(): CustomItemsTag
proc initCustomItemsTag*(this: CustomItemsTag)

import admin/taghelpers/CustomItemsHelperFactory as CustomItemsHelperFactoryModule
export CustomItemsHelperFactoryModule
import admin/taghelpers/CustomItemsRequestHelperFactory as CustomItemsRequestHelperFactoryModule
export CustomItemsRequestHelperFactoryModule


proc initCustomItemsTag*(this: CustomItemsTag) =
        initTableTag(this)
        this.setTagHelperFactory(newCustomItemsHelperFactory())
        this.setTagRequestHelperFactory(newCustomItemsRequestHelperFactory())

proc newCustomItemsTag*(): CustomItemsTag =
    result = jnewNamed(CustomItemsTag(), "admin.tags.CustomItemsTag")
    initCustomItemsTag(result)

when declared(newCustomItemsTagHook0):
    newCustomItemsTagHook0 = proc (): TableTag = newCustomItemsTag()

