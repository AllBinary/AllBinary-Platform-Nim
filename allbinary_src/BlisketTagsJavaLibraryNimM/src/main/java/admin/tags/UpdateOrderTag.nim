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
    UpdateOrderTag* = ref object of TableTag

proc newUpdateOrderTag*(): UpdateOrderTag
proc initUpdateOrderTag*(this: UpdateOrderTag)

import admin/taghelpers/UpdateOrderHelperFactory as UpdateOrderHelperFactoryModule
export UpdateOrderHelperFactoryModule


proc initUpdateOrderTag*(this: UpdateOrderTag) =
        initTableTag(this)
        this.setTagHelperFactory(newUpdateOrderHelperFactory())
        this.setTagRequestHelperFactory(newUpdateOrderHelperFactory())

proc newUpdateOrderTag*(): UpdateOrderTag =
    result = jnewNamed(UpdateOrderTag(), "admin.tags.UpdateOrderTag")
    initUpdateOrderTag(result)

when declared(newUpdateOrderTagHook0):
    newUpdateOrderTagHook0 = proc (): TableTag = newUpdateOrderTag()

