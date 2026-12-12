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
    InitTag* = ref object of TableTag

proc newInitTag*(): InitTag
proc initInitTag*(this: InitTag)

import admin/taghelpers/InitHelperFactory as InitHelperFactoryModule
export InitHelperFactoryModule


proc initInitTag*(this: InitTag) =
        initTableTag(this)
        this.setTagHelperFactory(newInitHelperFactory())
        this.setTagRequestHelperFactory(newInitHelperFactory())

proc newInitTag*(): InitTag =
    result = jnewNamed(InitTag(), "admin.tags.InitTag")
    initInitTag(result)

when declared(newInitTagHook0):
    newInitTagHook0 = proc (): TableTag = newInitTag()

