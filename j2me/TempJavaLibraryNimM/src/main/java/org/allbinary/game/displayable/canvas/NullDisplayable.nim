# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

#Temp should not be in any build
type
    NullDisplayable* = ref object of Canvas

proc newNullDisplayable*(): NullDisplayable
proc initNullDisplayable*(this: NullDisplayable)
proc getInstance*(t: typedesc[NullDisplayable]): NullDisplayable {.discardable.}
method paint*(this: NullDisplayable, graphics: Graphics)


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


proc getInstance*(t: typedesc[NullDisplayable]): NullDisplayable {.discardable.} =
        return NullDisplayable.SINGLETON

proc initNullDisplayable*(this: NullDisplayable) =
        initCanvas(this)
        discard
        discard

proc newNullDisplayable*(): NullDisplayable =
    result = jnewNamed(NullDisplayable(), "org.allbinary.game.displayable.canvas.NullDisplayable")
    initNullDisplayable(result)

method paint*(this: NullDisplayable, graphics: Graphics) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullDisplayable() {.used.} =
        discard NullDisplayable.getInstance()
        discard NullDisplayable.SINGLETON


when defined(jClinits):
    proc jclinitNullDisplayable*() =
        discard NullDisplayable.SINGLETON


when declared(newNullDisplayableHook0):
    newNullDisplayableHook0 = proc (): Canvas = newNullDisplayable()

