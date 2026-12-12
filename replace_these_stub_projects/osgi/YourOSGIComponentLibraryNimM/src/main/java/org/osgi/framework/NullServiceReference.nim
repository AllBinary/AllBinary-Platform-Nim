#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    NullServiceReference* = ref object of JObject

proc newNullServiceReference*(): NullServiceReference
method getProperty*(this: NullServiceReference, key: string): JObject {.base, discardable.}
method getPropertyKeys*(this: NullServiceReference): JArray[string] {.base, discardable.}
method compareTo*(this: NullServiceReference, o: JObject): int32 {.base, discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initNullServiceReference*(this: NullServiceReference) =
    discard

proc newNullServiceReference*(): NullServiceReference =
    result = jnewNamed(NullServiceReference(), "org.osgi.framework.NullServiceReference")
    initNullServiceReference(result)

method getProperty*(this: NullServiceReference, key: string): JObject {.base, discardable.} =
        return NullUtil.getInstance().NULL_OBJECT

method getPropertyKeys*(this: NullServiceReference): JArray[string] {.base, discardable.} =
        return StringUtil.getInstance().getArrayInstance()

method compareTo*(this: NullServiceReference, o: JObject): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

