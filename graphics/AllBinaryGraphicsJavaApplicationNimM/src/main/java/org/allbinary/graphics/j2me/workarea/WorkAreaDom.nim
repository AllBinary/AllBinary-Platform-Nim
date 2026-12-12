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
# package org.allbinary.graphics.j2me.workarea

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    WorkAreaDom* = ref object of JObject
        name*: string
        canvasNodeList*: BasicArrayList

proc newWorkAreaDom*(document: Document): WorkAreaDom
proc initWorkAreaDom*(this: WorkAreaDom, document: Document)
method getName*(this: WorkAreaDom): string {.base, discardable.}
method getCanvasNodes*(this: WorkAreaDom): BasicArrayList {.base, discardable.}

var WorkAreaDom_WORKAREAValue: string
var WorkAreaDom_WORKAREASet = false
var WorkAreaDom_WORKAREAFailed = false
proc WORKAREA*(t: typedesc[WorkAreaDom]): string =
    if not WorkAreaDom_WORKAREASet:
        WorkAreaDom_WORKAREASet = true
        try:
            WorkAreaDom_WORKAREAValue = "workArea"
        except JException:
            WorkAreaDom_WORKAREAFailed = true
            raise
    elif WorkAreaDom_WORKAREAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkAreaDom")
    WorkAreaDom_WORKAREAValue

var WorkAreaDom_NAMEValue: string
var WorkAreaDom_NAMESet = false
var WorkAreaDom_NAMEFailed = false
proc NAME*(t: typedesc[WorkAreaDom]): string =
    if not WorkAreaDom_NAMESet:
        WorkAreaDom_NAMESet = true
        try:
            WorkAreaDom_NAMEValue = "name"
        except JException:
            WorkAreaDom_NAMEFailed = true
            raise
    elif WorkAreaDom_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkAreaDom")
    WorkAreaDom_NAMEValue

var WorkAreaDom_FRAMESValue: string
var WorkAreaDom_FRAMESSet = false
var WorkAreaDom_FRAMESFailed = false
proc FRAMES*(t: typedesc[WorkAreaDom]): string =
    if not WorkAreaDom_FRAMESSet:
        WorkAreaDom_FRAMESSet = true
        try:
            WorkAreaDom_FRAMESValue = "frames"
        except JException:
            WorkAreaDom_FRAMESFailed = true
            raise
    elif WorkAreaDom_FRAMESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkAreaDom")
    WorkAreaDom_FRAMESValue

import org/allbinary/dom/DomHelper as DomHelperModule
export DomHelperModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule


# Java field initializers run after the base initializer
proc initFieldsWorkAreaDom(this: WorkAreaDom) =
    this.name = ""
    
    discard

proc initWorkAreaDom*(this: WorkAreaDom, document: Document) =
        this.initFieldsWorkAreaDom()
        var workAreaNodeList: NodeList = document.getElementsByTagName(WorkAreaDom.WORKAREA)
        if (not jIsNil(workAreaNodeList)):
            var numberOfworkAreas: int32 = workAreaNodeList.getLength()
            if numberOfworkAreas == 1:
                var numberOfNodes: int32 = workAreaNodeList.getLength()
                var nameNode: Node = DomHelper.getInstance().searchNodeList(WorkAreaDom.NAME, workAreaNodeList.item(0).getChildNodes())
                var nameTextNode: Node = nameNode.getFirstChild()
                this.name = nameTextNode.getNodeValue()
                discard
            else:
                raise newJException("Exception", jstr("Wrong Number of WorkAreas: ") & jstr(numberOfworkAreas))
            this.canvasNodeList = DomHelper.getInstance().getChildrenWithoutTextNodes(WorkAreaDom.FRAMES, workAreaNodeList.item(0).getChildNodes())
            discard
        else:
            raise newJException("Exception", "workArea Node Not Found")

proc newWorkAreaDom*(document: Document): WorkAreaDom =
    result = jnewNamed(WorkAreaDom(), "org.allbinary.graphics.j2me.workarea.WorkAreaDom")
    initWorkAreaDom(result, document)

method getName*(this: WorkAreaDom): string {.base, discardable.} =
        return this.name

method getCanvasNodes*(this: WorkAreaDom): BasicArrayList {.base, discardable.} =
        return this.canvasNodeList

