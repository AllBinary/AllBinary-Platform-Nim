#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ExceptionFactory* = ref object of JObject

proc newExceptionFactory*(): ExceptionFactory
proc createThrowable*(t: typedesc[ExceptionFactory], message: string): JException {.discardable.}



proc initExceptionFactory*(this: ExceptionFactory) =
    discard

proc newExceptionFactory*(): ExceptionFactory =
    result = jnewNamed(ExceptionFactory(), "org.allbinary.logic.communication.log.ExceptionFactory")
    initExceptionFactory(result)

proc createThrowable*(t: typedesc[ExceptionFactory], message: string): JException {.discardable.} =
        return newJException("Throwable", message)

when defined(jStaticCheck):
    proc jStaticCheckExceptionFactory() {.used.} =
        discard ExceptionFactory.createThrowable(default(string))


