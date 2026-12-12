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
    AdminConfigurationTag* = ref object of TableTag

proc newAdminConfigurationTag*(): AdminConfigurationTag
proc initAdminConfigurationTag*(this: AdminConfigurationTag)

import admin/taghelpers/AdminConfigurationHelperFactory as AdminConfigurationHelperFactoryModule
export AdminConfigurationHelperFactoryModule
import admin/taghelpers/AdminConfigurationRequestHelperFactory as AdminConfigurationRequestHelperFactoryModule
export AdminConfigurationRequestHelperFactoryModule


proc initAdminConfigurationTag*(this: AdminConfigurationTag) =
        initTableTag(this)
        this.setTagHelperFactory(newAdminConfigurationHelperFactory())
        this.setTagRequestHelperFactory(newAdminConfigurationRequestHelperFactory())

proc newAdminConfigurationTag*(): AdminConfigurationTag =
    result = jnewNamed(AdminConfigurationTag(), "admin.tags.AdminConfigurationTag")
    initAdminConfigurationTag(result)

when declared(newAdminConfigurationTagHook0):
    newAdminConfigurationTagHook0 = proc (): TableTag = newAdminConfigurationTag()

