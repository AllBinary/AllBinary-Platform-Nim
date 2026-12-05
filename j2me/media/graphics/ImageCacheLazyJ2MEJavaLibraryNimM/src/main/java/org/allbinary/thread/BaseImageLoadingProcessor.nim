#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.thread

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BaseImageLoadingProcessor* = ref object of JObject

proc newBaseImageLoadingProcessor*(): BaseImageLoadingProcessor
proc getInstance*(t: typedesc[BaseImageLoadingProcessor]): BaseImageLoadingProcessor {.discardable.}
method runTask*(this: BaseImageLoadingProcessor) {.base.}


var BaseImageLoadingProcessor_instanceValue: BaseImageLoadingProcessor
var BaseImageLoadingProcessor_instanceSet = false
proc instance*(t: typedesc[BaseImageLoadingProcessor]): BaseImageLoadingProcessor =
    if not BaseImageLoadingProcessor_instanceSet:
        BaseImageLoadingProcessor_instanceSet = true
        BaseImageLoadingProcessor_instanceValue = newBaseImageLoadingProcessor()
    BaseImageLoadingProcessor_instanceValue


proc initBaseImageLoadingProcessor*(this: BaseImageLoadingProcessor) =
    discard

proc newBaseImageLoadingProcessor*(): BaseImageLoadingProcessor =
    result = BaseImageLoadingProcessor()
    initBaseImageLoadingProcessor(result)

proc getInstance*(t: typedesc[BaseImageLoadingProcessor]): BaseImageLoadingProcessor {.discardable.} =
        return BaseImageLoadingProcessor.instance

method runTask*(this: BaseImageLoadingProcessor) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckBaseImageLoadingProcessor() {.used.} =
        discard BaseImageLoadingProcessor.getInstance()
        discard BaseImageLoadingProcessor.instance


