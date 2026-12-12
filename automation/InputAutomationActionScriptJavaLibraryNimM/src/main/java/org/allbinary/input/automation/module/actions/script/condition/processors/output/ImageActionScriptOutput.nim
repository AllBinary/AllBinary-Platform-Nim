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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/BasicProfileActionScriptOutput as BasicProfileActionScriptOutputModule
export BasicProfileActionScriptOutputModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputInterface as ImageActionScriptOutputInterfaceModule
export ImageActionScriptOutputInterfaceModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes as ImageTypesModule
export ImageTypesModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputJPanel as ImageActionScriptOutputJPanelModule
export ImageActionScriptOutputJPanelModule

type
    ImageActionScriptOutput* = ref object of BasicProfileActionScriptOutput
        logUtilOfImageActionScriptOutput*: LogUtil
        saved*: bool
        display*: bool
        imageTypes*: ImageTypes
        actionScriptOutputJPanel*: ImageActionScriptOutputJPanel

converter jAsImageActionScriptOutputInterface*(value: ImageActionScriptOutput): ImageActionScriptOutputInterface = cast[ImageActionScriptOutputInterface](value)
converter jAsProfileActionScriptOutputInterface*(value: ImageActionScriptOutput): ProfileActionScriptOutputInterface = cast[ProfileActionScriptOutputInterface](value)
converter jAsProfileActionScriptProcessorInterface*(value: ImageActionScriptOutput): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: ImageActionScriptOutput): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: ImageActionScriptOutput): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: ImageActionScriptOutput): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: ImageActionScriptOutput): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newImageActionScriptOutput*(node: Node): ImageActionScriptOutput
proc newImageActionScriptOutput*(): ImageActionScriptOutput
proc initImageActionScriptOutput*(this: ImageActionScriptOutput, node: Node)
proc initImageActionScriptOutput*(this: ImageActionScriptOutput)
method getActionScriptOutputJPanel*(this: ImageActionScriptOutput): ImageActionScriptOutputJPanel {.discardable.}
method toHashMap*(this: ImageActionScriptOutput): HashMap {.discardable.}
method toXmlNode*(this: ImageActionScriptOutput, document: Document): Node {.discardable.}
method process*(this: ImageActionScriptOutput, frame: int64)
method showDialog*(this: ImageActionScriptOutput)
method isSaved*(this: ImageActionScriptOutput): bool {.discardable.}
method setSaved*(this: ImageActionScriptOutput, saved: bool)
method isDisplay*(this: ImageActionScriptOutput): bool {.discardable.}
method setDisplay*(this: ImageActionScriptOutput, display: bool)
method future_toString*(this: ImageActionScriptOutput): string {.discardable.}
method log*(this: ImageActionScriptOutput)
method getImageTypes*(this: ImageActionScriptOutput): ImageTypes {.discardable.}
method setImageTypes*(this: ImageActionScriptOutput, imageTypes: ImageTypes)

var ImageActionScriptOutput_NAMEValue: string
var ImageActionScriptOutput_NAMESet = false
var ImageActionScriptOutput_NAMEFailed = false
proc NAME*(t: typedesc[ImageActionScriptOutput]): string =
    if not ImageActionScriptOutput_NAMESet:
        ImageActionScriptOutput_NAMESet = true
        try:
            ImageActionScriptOutput_NAMEValue = "Captures"
        except JException:
            ImageActionScriptOutput_NAMEFailed = true
            raise
    elif ImageActionScriptOutput_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutput")
    ImageActionScriptOutput_NAMEValue

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputData as ImageActionScriptOutputDataModule
export ImageActionScriptOutputDataModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputProcessor as ImageActionScriptOutputProcessorModule
export ImageActionScriptOutputProcessorModule


# Java field initializers run after the base initializer
proc initFieldsImageActionScriptOutput(this: ImageActionScriptOutput) =
    this.logUtilOfImageActionScriptOutput = LogUtil.getInstance()
    this.saved = false
    this.display = false
    
    
    discard

proc initImageActionScriptOutput*(this: ImageActionScriptOutput, node: Node) =
        initBasicProfileActionScriptOutput(this, ImageActionScriptOutput.NAME, node)
        this.initFieldsImageActionScriptOutput()
        this.logUtilOfImageActionScriptOutput.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var actionNode: Node = DomSearchHelper.getNode(ImageActionScriptOutputData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().compareTo(ImageActionScriptOutputData.SAVE) == 0:
                        var booleanString: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setSaved(booleanString.booleanValue())
                        discard
                    elif childNode.getNodeName().compareTo(ImageActionScriptOutputData.DISPLAY) == 0:
                        var booleanString: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setSaved(booleanString.booleanValue())
                        discard
                    elif childNode.getNodeName().compareTo(ImageActionScriptOutputData.TYPES) == 0:
                        this.setImageTypes(newImageTypes(childNode))
                        discard
                    else:
                        raise newJException("Exception", "Action Script Output Unknown Node")
        else:
            raise newJException("Exception", "Action Script Output Node Null")
        this.setAllowsChildren(false)
        this.actionScriptOutputJPanel = newImageActionScriptOutputJPanel(this)

proc newImageActionScriptOutput*(node: Node): ImageActionScriptOutput =
    result = jnewNamed(ImageActionScriptOutput(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput")
    initImageActionScriptOutput(result, node)

proc initImageActionScriptOutput*(this: ImageActionScriptOutput) =
        initBasicProfileActionScriptOutput(this, ImageActionScriptOutput.NAME)
        this.initFieldsImageActionScriptOutput()
        this.setImageTypes(newImageTypes())
        this.setAllowsChildren(false)
        this.actionScriptOutputJPanel = newImageActionScriptOutputJPanel(this)

proc newImageActionScriptOutput*(): ImageActionScriptOutput =
    result = jnewNamed(ImageActionScriptOutput(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput")
    initImageActionScriptOutput(result)

method getActionScriptOutputJPanel*(this: ImageActionScriptOutput): ImageActionScriptOutputJPanel {.discardable.} =
        return this.actionScriptOutputJPanel

method toHashMap*(this: ImageActionScriptOutput): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(ImageActionScriptOutputData.DISPLAY, jstr(this.isDisplay()))
        hashMap.put(ImageActionScriptOutputData.SAVE, jstr(this.isSaved()))
        this.logUtilOfImageActionScriptOutput.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: ImageActionScriptOutput, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptOutput(this).toXmlNode(document))
        var newNode: Node = ModDomHelper.createNodeWithValueNodes(document, ImageActionScriptOutputData.NAME, this.toHashMap())
        newNode.appendChild(this.getImageTypes().toXmlNode(document))
        node.appendChild(newNode)
        return node

method process*(this: ImageActionScriptOutput, frame: int64) =
        ImageActionScriptOutputProcessor.process(this, frame)

method showDialog*(this: ImageActionScriptOutput) =
        this.actionScriptOutputJPanel.getCapturedImageActionJDialog().setVisible(true)

method isSaved*(this: ImageActionScriptOutput): bool {.discardable.} =
        return this.saved

method setSaved*(this: ImageActionScriptOutput, saved: bool) =
        this.saved = saved

method isDisplay*(this: ImageActionScriptOutput): bool {.discardable.} =
        return this.display

method setDisplay*(this: ImageActionScriptOutput, display: bool) =
        this.display = display

method future_toString*(this: ImageActionScriptOutput): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(" Is Save: ")
        stringBuffer.appendboolean(this.isSaved())
        stringBuffer.append(" Is Display: ")
        stringBuffer.appendboolean(this.isDisplay())
        stringBuffer.append(" ")
        stringBuffer.append(this.getImageTypes().toString())
        return stringBuffer.toString()

method log*(this: ImageActionScriptOutput) =
        this.logUtilOfImageActionScriptOutput.putF(this.future_toString(), this, "log")

method getImageTypes*(this: ImageActionScriptOutput): ImageTypes {.discardable.} =
        return this.imageTypes

method setImageTypes*(this: ImageActionScriptOutput, imageTypes: ImageTypes) =
        this.imageTypes = imageTypes

when declared(newImageActionScriptOutputHook1):
    newImageActionScriptOutputHook1 = proc (node: Node): BasicProfileActionScriptOutput = newImageActionScriptOutput(node)

when declared(newImageActionScriptOutputHook0):
    newImageActionScriptOutputHook0 = proc (): BasicProfileActionScriptOutput = newImageActionScriptOutput()

