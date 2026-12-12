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
    SpecialItemsTag* = ref object of TableTag

proc newSpecialItemsTag*(): SpecialItemsTag
proc initSpecialItemsTag*(this: SpecialItemsTag)

import admin/taghelpers/SpecialItemsHelperFactory as SpecialItemsHelperFactoryModule
export SpecialItemsHelperFactoryModule
import admin/taghelpers/SpecialItemsRequestHelperFactory as SpecialItemsRequestHelperFactoryModule
export SpecialItemsRequestHelperFactoryModule


proc initSpecialItemsTag*(this: SpecialItemsTag) =
        initTableTag(this)
        this.setTagHelperFactory(newSpecialItemsHelperFactory())
        this.setTagRequestHelperFactory(newSpecialItemsRequestHelperFactory())

proc newSpecialItemsTag*(): SpecialItemsTag =
    result = jnewNamed(SpecialItemsTag(), "admin.tags.SpecialItemsTag")
    initSpecialItemsTag(result)

when declared(newSpecialItemsTagHook0):
    newSpecialItemsTagHook0 = proc (): TableTag = newSpecialItemsTag()

