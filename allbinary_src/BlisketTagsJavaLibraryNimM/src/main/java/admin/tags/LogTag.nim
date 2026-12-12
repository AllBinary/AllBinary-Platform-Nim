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
    LogTag* = ref object of TableTag

proc newLogTag*(): LogTag
proc initLogTag*(this: LogTag)

import admin/taghelpers/LogHelperFactory as LogHelperFactoryModule
export LogHelperFactoryModule


proc initLogTag*(this: LogTag) =
        initTableTag(this)
        this.setTagHelperFactory(newLogHelperFactory())
        this.setTagRequestHelperFactory(newLogHelperFactory())

proc newLogTag*(): LogTag =
    result = jnewNamed(LogTag(), "admin.tags.LogTag")
    initLogTag(result)

when declared(newLogTagHook0):
    newLogTagHook0 = proc (): TableTag = newLogTag()

