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
    PermissionItemsTag* = ref object of TableTag

proc newPermissionItemsTag*(): PermissionItemsTag
proc initPermissionItemsTag*(this: PermissionItemsTag)

import admin/taghelpers/PermissionItemsHelperFactory as PermissionItemsHelperFactoryModule
export PermissionItemsHelperFactoryModule
import admin/taghelpers/PermissionItemsRequestHelperFactory as PermissionItemsRequestHelperFactoryModule
export PermissionItemsRequestHelperFactoryModule


proc initPermissionItemsTag*(this: PermissionItemsTag) =
        initTableTag(this)
        this.setTagHelperFactory(newPermissionItemsHelperFactory())
        this.setTagRequestHelperFactory(newPermissionItemsRequestHelperFactory())

proc newPermissionItemsTag*(): PermissionItemsTag =
    result = jnewNamed(PermissionItemsTag(), "admin.tags.PermissionItemsTag")
    initPermissionItemsTag(result)

when declared(newPermissionItemsTagHook0):
    newPermissionItemsTagHook0 = proc (): TableTag = newPermissionItemsTag()

