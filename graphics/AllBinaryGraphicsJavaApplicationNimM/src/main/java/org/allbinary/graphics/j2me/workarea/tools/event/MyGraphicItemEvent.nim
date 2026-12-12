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
# package org.allbinary.graphics.j2me.workarea.tools.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/EventObject as EventObjectModule
export EventObjectModule

type
    MyGraphicItemEvent* = ref object of EventObject

proc newMyGraphicItemEvent*(source: JObject): MyGraphicItemEvent
proc initMyGraphicItemEvent*(this: MyGraphicItemEvent, source: JObject)
method getSource*(this: MyGraphicItemEvent): JObject {.discardable.}
method toString*(this: MyGraphicItemEvent): string {.discardable.}
method getCommand*(this: MyGraphicItemEvent): string {.discardable.}
method getTreeNode*(this: MyGraphicItemEvent): MutableTreeNode {.discardable.}
method getAngle*(this: MyGraphicItemEvent): float64 {.discardable.}

import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventSource as MyGraphicItemEventSourceModule
export MyGraphicItemEventSourceModule


proc initMyGraphicItemEvent*(this: MyGraphicItemEvent, source: JObject) =
        initEventObject(this, source)

proc newMyGraphicItemEvent*(source: JObject): MyGraphicItemEvent =
    result = jnewNamed(MyGraphicItemEvent(), "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent")
    initMyGraphicItemEvent(result, source)

method getSource*(this: MyGraphicItemEvent): JObject {.discardable.} =
        return procCall(EventObject(this).getSource())

method toString*(this: MyGraphicItemEvent): string {.discardable.} =
        return procCall(EventObject(this).toString())

method getCommand*(this: MyGraphicItemEvent): string {.discardable.} =
        var myEventSource: MyGraphicItemEventSource = MyGraphicItemEventSource(JObject(this.getSource()))
        return myEventSource.getCommand()

method getTreeNode*(this: MyGraphicItemEvent): MutableTreeNode {.discardable.} =
        var myEventSource: MyGraphicItemEventSource = MyGraphicItemEventSource(JObject(this.getSource()))
        return myEventSource.getTreeNode()

method getAngle*(this: MyGraphicItemEvent): float64 {.discardable.} =
        var myEventSource: MyGraphicItemEventSource = MyGraphicItemEventSource(JObject(this.getSource()))
        return myEventSource.getAngle()

when declared(newMyGraphicItemEventHook1):
    newMyGraphicItemEventHook1 = proc (source: JObject): EventObject = newMyGraphicItemEvent(source)

