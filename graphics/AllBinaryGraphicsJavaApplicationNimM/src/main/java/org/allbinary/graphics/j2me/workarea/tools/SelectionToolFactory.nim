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
    SelectionToolFactory* = ref object of GraphicsItemInterfaceFactoryInterface

proc newSelectionToolFactory*(): SelectionToolFactory
method getInstance*(this: SelectionToolFactory, canvasJPanel: CanvasJPanel): GraphicItemInterface {.discardable.}

import org/allbinary/graphics/j2me/workarea/tools/SelectionTool as SelectionToolModule
export SelectionToolModule


proc initSelectionToolFactory*(this: SelectionToolFactory) =
    discard

proc newSelectionToolFactory*(): SelectionToolFactory =
    result = jnewNamed(SelectionToolFactory(), "org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory")
    initSelectionToolFactory(result)

method getInstance*(this: SelectionToolFactory, canvasJPanel: CanvasJPanel): GraphicItemInterface {.discardable.} =
        return newSelectionTool(canvasJPanel)

