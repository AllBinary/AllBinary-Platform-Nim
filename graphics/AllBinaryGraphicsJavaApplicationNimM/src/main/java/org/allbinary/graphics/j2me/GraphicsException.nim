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
# package org.allbinary.graphics.j2me

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/GuiLog as GuiLogModule
export GuiLogModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    GraphicsException* = ref object of JException
        logUtil*: LogUtil
        guiLog*: GuiLog

proc newGraphicsException*(msg: string, obj: JObject, `method`: string): GraphicsException
proc newGraphicsException*(msg: string, className: string, `method`: string): GraphicsException
proc initGraphicsException*(this: GraphicsException, msg: string, obj: JObject, `method`: string)
proc initGraphicsException*(this: GraphicsException, msg: string, className: string, `method`: string)



# Java field initializers run after the base initializer
proc initFieldsGraphicsException(this: GraphicsException) =
    this.logUtil = LogUtil.getInstance()
    this.guiLog = GuiLog.getInstance()
    discard

proc initGraphicsException*(this: GraphicsException, msg: string, obj: JObject, `method`: string) =
        initJException(this, msg)
        this.initFieldsGraphicsException()
        try:
            this.guiLog.showDialog(msg)
            this.logUtil.put(msg, obj, `method`, this)
        except CatchableError as jcaught:
            discard

proc newGraphicsException*(msg: string, obj: JObject, `method`: string): GraphicsException =
    result = jnewNamed(GraphicsException(), "org.allbinary.graphics.j2me.GraphicsException")
    initGraphicsException(result, msg, obj, `method`)

proc initGraphicsException*(this: GraphicsException, msg: string, className: string, `method`: string) =
        initJException(this, msg)
        this.initFieldsGraphicsException()
        try:
            this.guiLog.showDialog(msg)
            this.logUtil.put(msg, className, `method`, this)
        except CatchableError as jcaught:
            discard

proc newGraphicsException*(msg: string, className: string, `method`: string): GraphicsException =
    result = jnewNamed(GraphicsException(), "org.allbinary.graphics.j2me.GraphicsException")
    initGraphicsException(result, msg, className, `method`)

when declared(newGraphicsExceptionHook3):
    newGraphicsExceptionHook3 = proc (msg: string, obj: JObject, `method`: string): JException = newGraphicsException(msg, obj, `method`)

when declared(newGraphicsExceptionHook3StringStringString):
    newGraphicsExceptionHook3StringStringString = proc (msg: string, className: string, `method`: string): JException = newGraphicsException(msg, className, `method`)

