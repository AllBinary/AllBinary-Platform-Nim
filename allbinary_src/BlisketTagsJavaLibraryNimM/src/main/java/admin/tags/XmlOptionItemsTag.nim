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
    XmlOptionItemsTag* = ref object of TableTag

proc newXmlOptionItemsTag*(): XmlOptionItemsTag
proc initXmlOptionItemsTag*(this: XmlOptionItemsTag)

import admin/taghelpers/XmlOptionItemsHelperFactory as XmlOptionItemsHelperFactoryModule
export XmlOptionItemsHelperFactoryModule
import admin/taghelpers/XmlOptionItemsRequestHelperFactory as XmlOptionItemsRequestHelperFactoryModule
export XmlOptionItemsRequestHelperFactoryModule


proc initXmlOptionItemsTag*(this: XmlOptionItemsTag) =
        initTableTag(this)
        this.setTagHelperFactory(newXmlOptionItemsHelperFactory())
        this.setTagRequestHelperFactory(newXmlOptionItemsRequestHelperFactory())

proc newXmlOptionItemsTag*(): XmlOptionItemsTag =
    result = jnewNamed(XmlOptionItemsTag(), "admin.tags.XmlOptionItemsTag")
    initXmlOptionItemsTag(result)

when declared(newXmlOptionItemsTagHook0):
    newXmlOptionItemsTagHook0 = proc (): TableTag = newXmlOptionItemsTag()

