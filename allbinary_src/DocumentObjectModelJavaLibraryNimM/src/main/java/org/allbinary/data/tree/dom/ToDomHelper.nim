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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ToDomHelper* = ref object of JObject

proc newToDomHelper*(): ToDomHelper
proc initToDomHelper*(this: ToDomHelper)
proc convertNull*(t: typedesc[ToDomHelper], value: string): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initToDomHelper*(this: ToDomHelper) =
        discard
        discard

proc newToDomHelper*(): ToDomHelper =
    result = jnewNamed(ToDomHelper(), "org.allbinary.data.tree.dom.ToDomHelper")
    initToDomHelper(result)

proc convertNull*(t: typedesc[ToDomHelper], value: string): string {.discardable.} =
        var value = value
        if (jIsNil(value)):
            value = StringUtil.getInstance().NULL_STRING
        return value

when defined(jStaticCheck):
    proc jStaticCheckToDomHelper() {.used.} =
        discard ToDomHelper.convertNull(default(string))


