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
# package org.allbinary.graphics.canvas.transition.progress

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/paint/PaintableInterface as PaintableInterfaceModule
export PaintableInterfaceModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    ProgressCanvasFactory* = ref object of JObject

proc newProgressCanvasFactory*(): ProgressCanvasFactory
proc getInstance*(t: typedesc[ProgressCanvasFactory]): ProgressCanvas {.discardable.}
proc getLazyInstance*(t: typedesc[ProgressCanvasFactory]): PaintableInterface {.discardable.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/graphics/canvas/transition/progress/AndroidBasicTitleProgressBar as AndroidBasicTitleProgressBarModule
export AndroidBasicTitleProgressBarModule

var ProgressCanvasFactory_PROGRESS_FORM_SCREENValue: JObject
var ProgressCanvasFactory_PROGRESS_FORM_SCREENSet = false
var ProgressCanvasFactory_PROGRESS_FORM_SCREENFailed = false
proc PROGRESS_FORM_SCREEN*(t: typedesc[ProgressCanvasFactory]): JObject =
    if not ProgressCanvasFactory_PROGRESS_FORM_SCREENSet:
        ProgressCanvasFactory_PROGRESS_FORM_SCREENSet = true
        try:
            ProgressCanvasFactory_PROGRESS_FORM_SCREENValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            ProgressCanvasFactory_PROGRESS_FORM_SCREENFailed = true
            raise
    elif ProgressCanvasFactory_PROGRESS_FORM_SCREENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ProgressCanvasFactory")
    ProgressCanvasFactory_PROGRESS_FORM_SCREENValue
proc `PROGRESS_FORM_SCREEN=`*(t: typedesc[ProgressCanvasFactory], value: JObject) =
    ProgressCanvasFactory_PROGRESS_FORM_SCREENSet = true
    ProgressCanvasFactory_PROGRESS_FORM_SCREENValue = value


proc initProgressCanvasFactory*(this: ProgressCanvasFactory) =
    discard

proc newProgressCanvasFactory*(): ProgressCanvasFactory =
    result = jnewNamed(ProgressCanvasFactory(), "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
    initProgressCanvasFactory(result)

proc getInstance*(t: typedesc[ProgressCanvasFactory]): ProgressCanvas {.discardable.} =
        if ProgressCanvasFactory.PROGRESS_FORM_SCREEN == NullUtil.getInstance().NULL_OBJECT:
            ProgressCanvasFactory.PROGRESS_FORM_SCREEN = newAndroidBasicTitleProgressBar(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
        return ProgressCanvas(JObject(ProgressCanvasFactory.PROGRESS_FORM_SCREEN))

proc getLazyInstance*(t: typedesc[ProgressCanvasFactory]): PaintableInterface {.discardable.} =
        return NullPaintable.getInstance()

when defined(jStaticCheck):
    proc jStaticCheckProgressCanvasFactory() {.used.} =
        discard ProgressCanvasFactory.getInstance()
        discard ProgressCanvasFactory.getLazyInstance()
        discard ProgressCanvasFactory.PROGRESS_FORM_SCREEN


when defined(jClinits):
    proc jclinitProgressCanvasFactory*() =
        discard ProgressCanvasFactory.PROGRESS_FORM_SCREEN


