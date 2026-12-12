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
# package org.allbinary.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/canvas/AndroidGameStatistics as AndroidGameStatisticsModule
export AndroidGameStatisticsModule

#ActualPlatform
type
    GameStatisticsFactory* = ref object of AndroidGameStatistics
        stringBuffer*: StringMaker

proc newGameStatisticsFactory*(): GameStatisticsFactory
proc getInstance*(t: typedesc[GameStatisticsFactory]): AndroidGameStatistics {.discardable.}
method add*(this: GameStatisticsFactory, string: string)
method toString*(this: GameStatisticsFactory): string {.discardable.}


var GameStatisticsFactory_SINGLETONValue: AndroidGameStatistics
var GameStatisticsFactory_SINGLETONSet = false
var GameStatisticsFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[GameStatisticsFactory]): AndroidGameStatistics =
    if not GameStatisticsFactory_SINGLETONSet:
        GameStatisticsFactory_SINGLETONSet = true
        try:
            GameStatisticsFactory_SINGLETONValue = newGameStatisticsFactory()
        except JException:
            GameStatisticsFactory_SINGLETONFailed = true
            raise
    elif GameStatisticsFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameStatisticsFactory")
    GameStatisticsFactory_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsGameStatisticsFactory(this: GameStatisticsFactory) =
    this.stringBuffer = newStringMaker()
    discard

proc initGameStatisticsFactory*(this: GameStatisticsFactory) =
    initAndroidGameStatistics(this)
    this.initFieldsGameStatisticsFactory()

proc newGameStatisticsFactory*(): GameStatisticsFactory =
    result = jnewNamed(GameStatisticsFactory(), "org.allbinary.canvas.GameStatisticsFactory")
    initGameStatisticsFactory(result)

proc getInstance*(t: typedesc[GameStatisticsFactory]): AndroidGameStatistics {.discardable.} =
        return GameStatisticsFactory.SINGLETON

method add*(this: GameStatisticsFactory, string: string) =
        if this.stringBuffer.length() > 12000:
            this.stringBuffer.delete(0, this.stringBuffer.length())
            this.stringBuffer.append("Old Stats Cleared")
        this.stringBuffer.append(string)

method toString*(this: GameStatisticsFactory): string {.discardable.} =
        return newStringMaker().append(procCall(AndroidGameStatistics(this).toString())).append(this.stringBuffer.toString()).toString()

when defined(jStaticCheck):
    proc jStaticCheckGameStatisticsFactory() {.used.} =
        discard GameStatisticsFactory.getInstance()
        discard GameStatisticsFactory.SINGLETON


when defined(jClinits):
    proc jclinitGameStatisticsFactory*() =
        discard GameStatisticsFactory.SINGLETON


when declared(newGameStatisticsFactoryHook0):
    newGameStatisticsFactoryHook0 = proc (): AndroidGameStatistics = newGameStatisticsFactory()

