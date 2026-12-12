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
    ThreadPoolStrings* = ref object of JObject
        ADD_TASK*: string
        START_TASK*: string
        COMPLETE_TASK*: string

proc newThreadPoolStrings*(): ThreadPoolStrings
proc getInstance*(t: typedesc[ThreadPoolStrings]): ThreadPoolStrings {.discardable.}


var ThreadPoolStrings_instanceValue: ThreadPoolStrings
var ThreadPoolStrings_instanceSet = false
var ThreadPoolStrings_instanceFailed = false
proc instance*(t: typedesc[ThreadPoolStrings]): ThreadPoolStrings =
    if not ThreadPoolStrings_instanceSet:
        ThreadPoolStrings_instanceSet = true
        try:
            ThreadPoolStrings_instanceValue = newThreadPoolStrings()
        except JException:
            ThreadPoolStrings_instanceFailed = true
            raise
    elif ThreadPoolStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ThreadPoolStrings")
    ThreadPoolStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsThreadPoolStrings(this: ThreadPoolStrings) =
    this.ADD_TASK = "addTask"
    this.START_TASK = "Started Task: "
    this.COMPLETE_TASK = "Completed Task: "
    discard

proc initThreadPoolStrings*(this: ThreadPoolStrings) =
    this.initFieldsThreadPoolStrings()

proc newThreadPoolStrings*(): ThreadPoolStrings =
    result = jnewNamed(ThreadPoolStrings(), "org.allbinary.thread.ThreadPoolStrings")
    initThreadPoolStrings(result)

proc getInstance*(t: typedesc[ThreadPoolStrings]): ThreadPoolStrings {.discardable.} =
        return ThreadPoolStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckThreadPoolStrings() {.used.} =
        discard ThreadPoolStrings.getInstance()
        discard ThreadPoolStrings.instance


when defined(jClinits):
    proc jclinitThreadPoolStrings*() =
        discard ThreadPoolStrings.instance


