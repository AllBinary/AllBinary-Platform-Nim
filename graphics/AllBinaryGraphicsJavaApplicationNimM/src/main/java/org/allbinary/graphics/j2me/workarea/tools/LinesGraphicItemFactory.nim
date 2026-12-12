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
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/j2me/workarea/canvas/CanvasJPanel as CanvasJPanelModule
export CanvasJPanelModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicsItemInterfaceFactoryInterface as GraphicsItemInterfaceFactoryInterfaceModule
export GraphicsItemInterfaceFactoryInterfaceModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule

type
    LinesGraphicItemFactory* = ref object of GraphicsItemInterfaceFactoryInterface

proc newLinesGraphicItemFactory*(): LinesGraphicItemFactory
method getInstance*(this: LinesGraphicItemFactory, canvasJPanel: CanvasJPanel): GraphicItemInterface {.discardable.}

import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule


proc initLinesGraphicItemFactory*(this: LinesGraphicItemFactory) =
    discard

proc newLinesGraphicItemFactory*(): LinesGraphicItemFactory =
    result = jnewNamed(LinesGraphicItemFactory(), "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory")
    initLinesGraphicItemFactory(result)

method getInstance*(this: LinesGraphicItemFactory, canvasJPanel: CanvasJPanel): GraphicItemInterface {.discardable.} =
        return newLinesGraphicItem()

