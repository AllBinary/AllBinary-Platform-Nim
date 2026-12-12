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

type
    MyCanvasEventSource* = ref object of JObject
        command*: string
        treeNode*: MutableTreeNode
        angle*: float64

proc newMyCanvasEventSource*(command: string, treeNode: MutableTreeNode): MyCanvasEventSource
proc newMyCanvasEventSource*(command: string, angle: float64, treeNode: MutableTreeNode): MyCanvasEventSource
proc initMyCanvasEventSource*(this: MyCanvasEventSource, command: string, treeNode: MutableTreeNode)
proc initMyCanvasEventSource*(this: MyCanvasEventSource, command: string, angle: float64, treeNode: MutableTreeNode)
method getCommand*(this: MyCanvasEventSource): string {.base, discardable.}
method getTreeNode*(this: MyCanvasEventSource): MutableTreeNode {.base, discardable.}
method getAngle*(this: MyCanvasEventSource): float64 {.base, discardable.}
method setAngle*(this: MyCanvasEventSource, angle: float64) {.base.}



# Java field initializers run after the base initializer
proc initFieldsMyCanvasEventSource(this: MyCanvasEventSource) =
    
    
    this.angle = 0.0
    discard

proc initMyCanvasEventSource*(this: MyCanvasEventSource, command: string, treeNode: MutableTreeNode) =
        this.initFieldsMyCanvasEventSource()
        this.command = command
        this.treeNode = treeNode

proc newMyCanvasEventSource*(command: string, treeNode: MutableTreeNode): MyCanvasEventSource =
    result = jnewNamed(MyCanvasEventSource(), "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource")
    initMyCanvasEventSource(result, command, treeNode)

proc initMyCanvasEventSource*(this: MyCanvasEventSource, command: string, angle: float64, treeNode: MutableTreeNode) =
        this.initFieldsMyCanvasEventSource()
        this.command = command
        this.treeNode = treeNode
        this.setAngle(angle)

proc newMyCanvasEventSource*(command: string, angle: float64, treeNode: MutableTreeNode): MyCanvasEventSource =
    result = jnewNamed(MyCanvasEventSource(), "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource")
    initMyCanvasEventSource(result, command, angle, treeNode)

method getCommand*(this: MyCanvasEventSource): string {.base, discardable.} =
        return this.command

method getTreeNode*(this: MyCanvasEventSource): MutableTreeNode {.base, discardable.} =
        return this.treeNode

method getAngle*(this: MyCanvasEventSource): float64 {.base, discardable.} =
        return this.angle

method setAngle*(this: MyCanvasEventSource, angle: float64) {.base.} =
        this.angle = angle

