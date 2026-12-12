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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicsItemInterfaceFactoryInterface as GraphicsItemInterfaceFactoryInterfaceModule
export GraphicsItemInterfaceFactoryInterfaceModule

type
    GraphicItemFactory* = ref object of JObject
        graphicItems*: HashMap
        DEFAULT*: GraphicsItemInterfaceFactoryInterface

proc newGraphicItemFactory*(): GraphicItemFactory
proc initGraphicItemFactory*(this: GraphicItemFactory)
proc getInstance*(t: typedesc[GraphicItemFactory]): GraphicItemFactory {.discardable.}
method getInstance*(this: GraphicItemFactory, itemName: string): GraphicsItemInterfaceFactoryInterface {.base, discardable.}
method getInstance*(this: GraphicItemFactory, graphicItemNodeList: BasicArrayList): HashMap {.base, discardable.}

import org/allbinary/log/LOGGING as LOGGINGModule
export LOGGINGModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/graphics/j2me/workarea/tools/SelectionToolFactory as SelectionToolFactoryModule
export SelectionToolFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItemFactory as LinesGraphicItemFactoryModule
export LinesGraphicItemFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemBuilder as GraphicItemBuilderModule
export GraphicItemBuilderModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule

var GraphicItemFactory_instanceValue: GraphicItemFactory
var GraphicItemFactory_instanceSet = false
var GraphicItemFactory_instanceFailed = false
proc instance*(t: typedesc[GraphicItemFactory]): GraphicItemFactory =
    if not GraphicItemFactory_instanceSet:
        GraphicItemFactory_instanceSet = true
        try:
            GraphicItemFactory_instanceValue = newGraphicItemFactory()
        except JException:
            GraphicItemFactory_instanceFailed = true
            raise
    elif GraphicItemFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GraphicItemFactory")
    GraphicItemFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGraphicItemFactory(this: GraphicItemFactory) =
    
    this.DEFAULT = newSelectionToolFactory()
    discard

proc getInstance*(t: typedesc[GraphicItemFactory]): GraphicItemFactory {.discardable.} =
        return GraphicItemFactory.instance

proc initGraphicItemFactory*(this: GraphicItemFactory) =
        this.initFieldsGraphicItemFactory()
        this.graphicItems = StdUtil.getInstance().createHashMap()
        this.graphicItems.put(LinesGraphicItem.getStaticName(), newLinesGraphicItemFactory())

proc newGraphicItemFactory*(): GraphicItemFactory =
    result = jnewNamed(GraphicItemFactory(), "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory")
    initGraphicItemFactory(result)

method getInstance*(this: GraphicItemFactory, itemName: string): GraphicsItemInterfaceFactoryInterface {.base, discardable.} =
        var graphicsItemInterfaceFactoryInterface: GraphicsItemInterfaceFactoryInterface = GraphicsItemInterfaceFactoryInterface(JObject(this.graphicItems.get(itemName)))
        if (jIsNil(graphicsItemInterfaceFactoryInterface)):
            graphicsItemInterfaceFactoryInterface = this.DEFAULT
        return graphicsItemInterfaceFactoryInterface

method getInstance*(this: GraphicItemFactory, graphicItemNodeList: BasicArrayList): HashMap {.base, discardable.} =
        var numberOfItems: int32 = graphicItemNodeList.size()
        var graphicItemHashMap: HashMap = StdUtil.getInstance().createHashMap()
        if LOGGING.contains(LOGGING.MENUEVENT):
            discard
        block:
            var index: int32 = 0
            while index < numberOfItems:
                defer: index = index +% 1
                var graphicItem: GraphicItemInterface = GraphicItemBuilder.getInstance(Node(JObject(graphicItemNodeList.get(index))))
                graphicItemHashMap.put(graphicItem.getTreeNode(), graphicItem)
        return graphicItemHashMap

when defined(jStaticCheck):
    proc jStaticCheckGraphicItemFactory() {.used.} =
        discard GraphicItemFactory.getInstance()
        discard GraphicItemFactory.instance


when defined(jClinits):
    proc jclinitGraphicItemFactory*() =
        discard GraphicItemFactory.instance


