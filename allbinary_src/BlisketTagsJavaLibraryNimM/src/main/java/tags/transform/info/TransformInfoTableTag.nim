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
# package tags.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    TransformInfoTableTag* = ref object of TableTag

proc newTransformInfoTableTag*(): TransformInfoTableTag
proc initTransformInfoTableTag*(this: TransformInfoTableTag)

import taghelpers/transform/info/TransformInfoHelperFactory as TransformInfoHelperFactoryModule
export TransformInfoHelperFactoryModule


proc initTransformInfoTableTag*(this: TransformInfoTableTag) =
        initTableTag(this)
        this.setTagHelperFactory(newTransformInfoHelperFactory())

proc newTransformInfoTableTag*(): TransformInfoTableTag =
    result = jnewNamed(TransformInfoTableTag(), "tags.transform.info.TransformInfoTableTag")
    initTransformInfoTableTag(result)

when declared(newTransformInfoTableTagHook0):
    newTransformInfoTableTagHook0 = proc (): TableTag = newTransformInfoTableTag()

