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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoDomNode as TransformInfoDomNodeModule
export TransformInfoDomNodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoDomNodeView* = ref object of TransformInfoDomNode

converter jAsDomNodeInterface*(value: TransformInfoDomNodeView): DomNodeInterface = cast[DomNodeInterface](value)
proc newTransformInfoDomNodeView*(transformInfoInterface: TransformInfoInterface, mapping: string): TransformInfoDomNodeView
proc newTransformInfoDomNodeView*(transformInfoInterface: TransformInfoInterface): TransformInfoDomNodeView
proc newTransformInfoDomNodeView*(name: string, mappedName: string): TransformInfoDomNodeView
proc newTransformInfoDomNodeView*(name: string): TransformInfoDomNodeView
proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, transformInfoInterface: TransformInfoInterface, mapping: string)
proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, transformInfoInterface: TransformInfoInterface)
proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, name: string, mappedName: string)
proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, name: string)
method toXmlNode*(this: TransformInfoDomNodeView, document: Document): Node {.base, discardable.}

import org/w3c/dom/Attr as AttrModule
export AttrModule
import org/w3c/dom/NamedNodeMap as NamedNodeMapModule
export NamedNodeMapModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule


proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, transformInfoInterface: TransformInfoInterface, mapping: string) =
        initTransformInfoDomNode(this, transformInfoInterface, mapping)

proc newTransformInfoDomNodeView*(transformInfoInterface: TransformInfoInterface, mapping: string): TransformInfoDomNodeView =
    result = jnewNamed(TransformInfoDomNodeView(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView")
    initTransformInfoDomNodeView(result, transformInfoInterface, mapping)

proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoDomNode(this, transformInfoInterface)

proc newTransformInfoDomNodeView*(transformInfoInterface: TransformInfoInterface): TransformInfoDomNodeView =
    result = jnewNamed(TransformInfoDomNodeView(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView")
    initTransformInfoDomNodeView(result, transformInfoInterface)

proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, name: string, mappedName: string) =
        initTransformInfoDomNode(this, name, mappedName)

proc newTransformInfoDomNodeView*(name: string, mappedName: string): TransformInfoDomNodeView =
    result = jnewNamed(TransformInfoDomNodeView(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView")
    initTransformInfoDomNodeView(result, name, mappedName)

proc initTransformInfoDomNodeView*(this: TransformInfoDomNodeView, name: string) =
        initTransformInfoDomNode(this, name, nil)

proc newTransformInfoDomNodeView*(name: string): TransformInfoDomNodeView =
    result = jnewNamed(TransformInfoDomNodeView(), "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView")
    initTransformInfoDomNodeView(result, name)

method toXmlNode*(this: TransformInfoDomNodeView, document: Document): Node {.base, discardable.} =
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var subViewNode: Node = document.createElement(transformInfoData.NAME)
        var viewNameAttr: Attr = document.createAttribute(transformInfoData.NAME)
        viewNameAttr.setValue(this.getTransformInfoInterface().getName())
        var componentNodeAttributes: NamedNodeMap = subViewNode.getAttributes()
        componentNodeAttributes.setNamedItem(viewNameAttr)
        if (not jIsNil(this.getMappedName())):
            var mappedNameAttr: Attr = document.createAttribute(transformInfoData.MAPPED)
            mappedNameAttr.setValue(this.getMappedName())
            componentNodeAttributes.setNamedItem(mappedNameAttr)
        return subViewNode

when declared(newTransformInfoDomNodeViewHook2):
    newTransformInfoDomNodeViewHook2 = proc (transformInfoInterface: TransformInfoInterface, mapping: string): TransformInfoDomNode = newTransformInfoDomNodeView(transformInfoInterface, mapping)

when declared(newTransformInfoDomNodeViewHook1):
    newTransformInfoDomNodeViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TransformInfoDomNode = newTransformInfoDomNodeView(transformInfoInterface)

when declared(newTransformInfoDomNodeViewHook2StringString):
    newTransformInfoDomNodeViewHook2StringString = proc (name: string, mappedName: string): TransformInfoDomNode = newTransformInfoDomNodeView(name, mappedName)

when declared(newTransformInfoDomNodeViewHook1String):
    newTransformInfoDomNodeViewHook1String = proc (name: string): TransformInfoDomNode = newTransformInfoDomNodeView(name)

