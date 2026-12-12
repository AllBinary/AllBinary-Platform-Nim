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
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule

type
    BaseServiceReference* = ref object of ServiceReference

proc newBaseServiceReference*(): BaseServiceReference
method getProperty*(this: BaseServiceReference, key: string): JObject {.discardable.}
method getPropertyKeys*(this: BaseServiceReference): JArray[string] {.discardable.}
method compareTo*(this: BaseServiceReference, o: JObject): int32 {.discardable.}



proc initBaseServiceReference*(this: BaseServiceReference) =
    discard

proc newBaseServiceReference*(): BaseServiceReference =
    result = jnewNamed(BaseServiceReference(), "org.osgi.framework.BaseServiceReference")
    initBaseServiceReference(result)

method getProperty*(this: BaseServiceReference, key: string): JObject {.discardable.} =
        raise newJException("RuntimeException", "")

method getPropertyKeys*(this: BaseServiceReference): JArray[string] {.discardable.} =
        raise newJException("RuntimeException", "")

method compareTo*(this: BaseServiceReference, o: JObject): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

