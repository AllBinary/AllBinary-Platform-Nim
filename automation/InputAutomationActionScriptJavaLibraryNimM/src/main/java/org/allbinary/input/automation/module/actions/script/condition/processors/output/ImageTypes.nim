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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    ImageTypes* = ref object of JObject
        vector*: BasicArrayList

proc newImageTypes*(): ImageTypes
proc newImageTypes*(node: Node): ImageTypes
proc initImageTypes*(this: ImageTypes)
proc initImageTypes*(this: ImageTypes, node: Node)
proc valueOf*(t: typedesc[ImageTypes], anyType: JArray[JObject]): ImageTypes {.discardable.}
method getVector*(this: ImageTypes): BasicArrayList {.base, discardable.}
method toXmlNode*(this: ImageTypes, document: Document): Node {.base, discardable.}
method toString*(this: ImageTypes): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputData as ImageActionScriptOutputDataModule
export ImageActionScriptOutputDataModule


# Java field initializers run after the base initializer
proc initFieldsImageTypes(this: ImageTypes) =
    this.vector = newBasicArrayListD()
    discard

proc initImageTypes*(this: ImageTypes) =
        this.initFieldsImageTypes()
        discard

proc newImageTypes*(): ImageTypes =
    result = jnewNamed(ImageTypes(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes")
    initImageTypes(result)

proc initImageTypes*(this: ImageTypes, node: Node) =
        this.initFieldsImageTypes()
        var nodeList: NodeList = node.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var childNode: Node = nodeList.item(index)
                if childNode.getNodeName().compareTo(ImageActionScriptOutputData.TYPE) == 0:
                    var nextImageTypeString: string = DomNodeHelper.getTextNodeValue(childNode)
                    this.getVector().add(InputImageType.getInstance(nextImageTypeString))
                    discard
                else:
                    raise newJException("Exception", "ImageTypes Unknown Node")

proc newImageTypes*(node: Node): ImageTypes =
    result = jnewNamed(ImageTypes(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes")
    initImageTypes(result, node)

proc valueOf*(t: typedesc[ImageTypes], anyType: JArray[JObject]): ImageTypes {.discardable.} =
        var imageTypes: ImageTypes = newImageTypes()
        block:
            var index: int32 = 0
            while index < anyType.length:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType.getInstance(jCastString(anyType[index]))
                imageTypes.getVector().add(imageType)
        return imageTypes

method getVector*(this: ImageTypes): BasicArrayList {.base, discardable.} =
        return this.vector

method toXmlNode*(this: ImageTypes, document: Document): Node {.base, discardable.} =
        let newNode: Node = document.createElement(ImageActionScriptOutputData.TYPES)
        let size: int32 = this.vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType(JObject(this.vector.get(index)))
                newNode.appendChild(ModDomHelper.createTextNode(document, ImageActionScriptOutputData.TYPE, imageType.getName()))
        return newNode

method toString*(this: ImageTypes): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("ImageTypes: ")
        let size: int32 = this.vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType(JObject(this.vector.get(index)))
                stringBuffer.append(imageType.getName())
                if index < size -% 1:
                    stringBuffer.append(", ")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckImageTypes() {.used.} =
        discard ImageTypes.valueOf(default(JArray[JObject]))


