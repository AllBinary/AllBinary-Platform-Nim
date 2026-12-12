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
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/draw/CanvasDrawLineString as CanvasDrawLineStringModule
export CanvasDrawLineStringModule
import org/allbinary/graphics/paint/InitUpdatePaintable as InitUpdatePaintableModule
export InitUpdatePaintableModule
import org/allbinary/game/displayable/canvas/PreGameScrollSelectionForm as PreGameScrollSelectionFormModule
export PreGameScrollSelectionFormModule

type
    PreGameSelectorPaintable* = ref object of InitUpdatePaintable
        title*: string
        canvasDrawLineString*: CanvasDrawLineString
        preGameScrollSelectionForm*: PreGameScrollSelectionForm

proc newPreGameSelectorPaintable*(title: string, preGameScrollSelectionForm: PreGameScrollSelectionForm): PreGameSelectorPaintable
proc initPreGameSelectorPaintable*(this: PreGameSelectorPaintable, title: string, preGameScrollSelectionForm: PreGameScrollSelectionForm)
method update*(this: PreGameSelectorPaintable)
method paint*(this: PreGameSelectorPaintable, graphics: Graphics)
method getPreGameSelectionForm*(this: PreGameSelectorPaintable): PreGameScrollSelectionForm {.base, discardable.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule


# Java field initializers run after the base initializer
proc initFieldsPreGameSelectorPaintable(this: PreGameSelectorPaintable) =
    
    
    
    discard

proc initPreGameSelectorPaintable*(this: PreGameSelectorPaintable, title: string, preGameScrollSelectionForm: PreGameScrollSelectionForm) =
        initInitUpdatePaintable(this)
        this.initFieldsPreGameSelectorPaintable()
        this.title = title
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.canvasDrawLineString = newCanvasDrawLineString(displayInfo.getLastHalfWidth(), 0)
        this.preGameScrollSelectionForm = preGameScrollSelectionForm

proc newPreGameSelectorPaintable*(title: string, preGameScrollSelectionForm: PreGameScrollSelectionForm): PreGameSelectorPaintable =
    result = jnewNamed(PreGameSelectorPaintable(), "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable")
    initPreGameSelectorPaintable(result, title, preGameScrollSelectionForm)

method update*(this: PreGameSelectorPaintable) =
        var displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.canvasDrawLineString = newCanvasDrawLineString(displayInfo.getLastHalfWidth(), 0)

method paint*(this: PreGameSelectorPaintable, graphics: Graphics) =
        graphics.setColor(BasicColorFactory.getInstance().WHITE.intValue())
        this.canvasDrawLineString.paint(graphics, this.title, 0)
        this.getPreGameSelectionForm().paint(graphics)

method getPreGameSelectionForm*(this: PreGameSelectorPaintable): PreGameScrollSelectionForm {.base, discardable.} =
        return this.preGameScrollSelectionForm

when declared(newPreGameSelectorPaintableHook2):
    newPreGameSelectorPaintableHook2 = proc (title: string, preGameScrollSelectionForm: PreGameScrollSelectionForm): InitUpdatePaintable = newPreGameSelectorPaintable(title, preGameScrollSelectionForm)

