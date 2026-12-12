# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Canvas as JQ_javax_microedition_lcdui_CanvasModule
export JQ_javax_microedition_lcdui_CanvasModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/canvas/BaseGameStatistics as BaseGameStatisticsModule
export BaseGameStatisticsModule

#SWTToJ2ME
type
    NullDisplayable* = ref object of JQ_javax_microedition_lcdui_CanvasModule.Canvas
        baseGameStatistics*: BaseGameStatistics

proc newNullDisplayable*(): NullDisplayable
proc initNullDisplayable*(this: NullDisplayable)
proc getInstance*(t: typedesc[NullDisplayable]): NullDisplayable {.discardable.}
method paint*(this: NullDisplayable, graphics: Graphics)

import org/allbinary/canvas/GameStatisticsFactory as GameStatisticsFactoryModule
export GameStatisticsFactoryModule

var NullDisplayable_SINGLETONValue: NullDisplayable
var NullDisplayable_SINGLETONSet = false
var NullDisplayable_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[NullDisplayable]): NullDisplayable =
    if not NullDisplayable_SINGLETONSet:
        NullDisplayable_SINGLETONSet = true
        try:
            NullDisplayable_SINGLETONValue = newNullDisplayable()
        except JException:
            NullDisplayable_SINGLETONFailed = true
            raise
    elif NullDisplayable_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullDisplayable")
    NullDisplayable_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsNullDisplayable(this: NullDisplayable) =
    this.baseGameStatistics = GameStatisticsFactory.getInstance()
    discard

proc getInstance*(t: typedesc[NullDisplayable]): NullDisplayable {.discardable.} =
        return NullDisplayable.SINGLETON

proc initNullDisplayable*(this: NullDisplayable) =
        initCanvas(this)
        this.initFieldsNullDisplayable()
        discard

proc newNullDisplayable*(): NullDisplayable =
    result = jnewNamed(NullDisplayable(), "org.allbinary.game.displayable.canvas.NullDisplayable")
    initNullDisplayable(result)

method paint*(this: NullDisplayable, graphics: Graphics) =
        this.baseGameStatistics.nextRefresh()

when defined(jStaticCheck):
    proc jStaticCheckNullDisplayable() {.used.} =
        discard NullDisplayable.getInstance()
        discard NullDisplayable.SINGLETON


when defined(jClinits):
    proc jclinitNullDisplayable*() =
        discard NullDisplayable.SINGLETON


when declared(newNullDisplayableHook0):
    newNullDisplayableHook0 = proc (): Canvas = newNullDisplayable()

