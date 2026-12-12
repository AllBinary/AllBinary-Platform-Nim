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

type
    MyGraphicItemEventSource* = ref object of JObject
        command*: string
        treeNode*: MutableTreeNode
        angle*: float64

proc newMyGraphicItemEventSource*(command: string, treeNode: MutableTreeNode): MyGraphicItemEventSource
proc newMyGraphicItemEventSource*(command: string, angle: float64, treeNode: MutableTreeNode): MyGraphicItemEventSource
proc initMyGraphicItemEventSource*(this: MyGraphicItemEventSource, command: string, treeNode: MutableTreeNode)
proc initMyGraphicItemEventSource*(this: MyGraphicItemEventSource, command: string, angle: float64, treeNode: MutableTreeNode)
method getCommand*(this: MyGraphicItemEventSource): string {.base, discardable.}
method getTreeNode*(this: MyGraphicItemEventSource): MutableTreeNode {.base, discardable.}
method getAngle*(this: MyGraphicItemEventSource): float64 {.base, discardable.}
method setAngle*(this: MyGraphicItemEventSource, angle: float64) {.base.}



# Java field initializers run after the base initializer
proc initFieldsMyGraphicItemEventSource(this: MyGraphicItemEventSource) =
    
    
    this.angle = 0.0
    discard

proc initMyGraphicItemEventSource*(this: MyGraphicItemEventSource, command: string, treeNode: MutableTreeNode) =
        this.initFieldsMyGraphicItemEventSource()
        this.command = command
        this.treeNode = treeNode

proc newMyGraphicItemEventSource*(command: string, treeNode: MutableTreeNode): MyGraphicItemEventSource =
    result = jnewNamed(MyGraphicItemEventSource(), "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource")
    initMyGraphicItemEventSource(result, command, treeNode)

proc initMyGraphicItemEventSource*(this: MyGraphicItemEventSource, command: string, angle: float64, treeNode: MutableTreeNode) =
        this.initFieldsMyGraphicItemEventSource()
        this.command = command
        this.treeNode = treeNode
        this.setAngle(angle)

proc newMyGraphicItemEventSource*(command: string, angle: float64, treeNode: MutableTreeNode): MyGraphicItemEventSource =
    result = jnewNamed(MyGraphicItemEventSource(), "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource")
    initMyGraphicItemEventSource(result, command, angle, treeNode)

method getCommand*(this: MyGraphicItemEventSource): string {.base, discardable.} =
        return this.command

method getTreeNode*(this: MyGraphicItemEventSource): MutableTreeNode {.base, discardable.} =
        return this.treeNode

method getAngle*(this: MyGraphicItemEventSource): float64 {.base, discardable.} =
        return this.angle

method setAngle*(this: MyGraphicItemEventSource, angle: float64) {.base.} =
        this.angle = angle

