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
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule

type
    GraphicItemBuilder* = ref object of JObject

proc newGraphicItemBuilder*(): GraphicItemBuilder
proc initGraphicItemBuilder*(this: GraphicItemBuilder)
proc getInstance*(t: typedesc[GraphicItemBuilder], node: Node): GraphicItemInterface {.discardable.}

import org/allbinary/graphics/j2me/workarea/tools/PointsDomUtil as PointsDomUtilModule
export PointsDomUtilModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule


proc initGraphicItemBuilder*(this: GraphicItemBuilder) =
        discard
        discard

proc newGraphicItemBuilder*(): GraphicItemBuilder =
    result = jnewNamed(GraphicItemBuilder(), "org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder")
    initGraphicItemBuilder(result)

proc getInstance*(t: typedesc[GraphicItemBuilder], node: Node): GraphicItemInterface {.discardable.} =
        var graphicItemName: string = node.getNodeName()
        if jCompareTo(graphicItemName, PointsDomUtil.getInstance().LINES) == 0:
            return newLinesGraphicItem(node)
        else:
            raise newJException("Exception", jstr("Graphic Item Does Not Exist: ") & jstr(graphicItemName))

when defined(jStaticCheck):
    proc jStaticCheckGraphicItemBuilder() {.used.} =
        discard GraphicItemBuilder.getInstance(default(Node))


