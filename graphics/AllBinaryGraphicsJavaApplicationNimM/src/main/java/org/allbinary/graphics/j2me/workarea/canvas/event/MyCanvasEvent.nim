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
# package org.allbinary.graphics.j2me.workarea.canvas.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/EventObject as EventObjectModule
export EventObjectModule

type
    MyCanvasEvent* = ref object of EventObject

proc newMyCanvasEvent*(source: JObject): MyCanvasEvent
proc initMyCanvasEvent*(this: MyCanvasEvent, source: JObject)
method getSource*(this: MyCanvasEvent): JObject {.discardable.}
method toString*(this: MyCanvasEvent): string {.discardable.}
method getCommand*(this: MyCanvasEvent): string {.discardable.}
method getTreeNode*(this: MyCanvasEvent): MutableTreeNode {.discardable.}
method getAngle*(this: MyCanvasEvent): float64 {.discardable.}

import org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventSource as MyCanvasEventSourceModule
export MyCanvasEventSourceModule


proc initMyCanvasEvent*(this: MyCanvasEvent, source: JObject) =
        initEventObject(this, source)

proc newMyCanvasEvent*(source: JObject): MyCanvasEvent =
    result = jnewNamed(MyCanvasEvent(), "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent")
    initMyCanvasEvent(result, source)

method getSource*(this: MyCanvasEvent): JObject {.discardable.} =
        return procCall(EventObject(this).getSource())

method toString*(this: MyCanvasEvent): string {.discardable.} =
        return procCall(EventObject(this).toString())

method getCommand*(this: MyCanvasEvent): string {.discardable.} =
        var myEventSource: MyCanvasEventSource = MyCanvasEventSource(JObject(this.getSource()))
        return myEventSource.getCommand()

method getTreeNode*(this: MyCanvasEvent): MutableTreeNode {.discardable.} =
        var myEventSource: MyCanvasEventSource = MyCanvasEventSource(JObject(this.getSource()))
        return myEventSource.getTreeNode()

method getAngle*(this: MyCanvasEvent): float64 {.discardable.} =
        var myEventSource: MyCanvasEventSource = MyCanvasEventSource(JObject(this.getSource()))
        return myEventSource.getAngle()

when declared(newMyCanvasEventHook1):
    newMyCanvasEventHook1 = proc (source: JObject): EventObject = newMyCanvasEvent(source)

