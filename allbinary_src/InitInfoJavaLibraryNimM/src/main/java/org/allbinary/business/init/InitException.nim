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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InitException* = ref object of JException

proc newInitException*(): InitException
proc newInitException*(msg: string): InitException
proc initInitException*(this: InitException)
proc initInitException*(this: InitException, msg: string)



proc initInitException*(this: InitException) =
        when declared(initException): initException(this)
        discard
        discard

proc newInitException*(): InitException =
    result = jnewNamed(InitException(), "org.allbinary.business.init.InitException")
    initInitException(result)

proc initInitException*(this: InitException, msg: string) =
        initJException(this, msg)

proc newInitException*(msg: string): InitException =
    result = jnewNamed(InitException(), "org.allbinary.business.init.InitException")
    initInitException(result, msg)

when declared(newInitExceptionHook0):
    newInitExceptionHook0 = proc (): JException = newInitException()

when declared(newInitExceptionHook1):
    newInitExceptionHook1 = proc (msg: string): JException = newInitException(msg)

