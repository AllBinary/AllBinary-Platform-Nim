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
# package org.allbinary.logic.visual.dhtml.style.color

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    ColorsView* = ref object of DomNodeInterface
        commonPhoneStrings*: CommonPhoneStrings
        HEXRADIX*: int32
        MAX*: int32
        delta*: int32

proc newColorsView*(): ColorsView
proc initColorsView*(this: ColorsView)
method getColorNode*(this: ColorsView, document: Document, redIndex: int32, greenIndex: int32, blueIndex: int32): Node {.base, discardable.}
method toXmlNode*(this: ColorsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/dhtml/style/color/ColorData as ColorDataModule
export ColorDataModule
import org/allbinary/logic/visual/dhtml/style/color/ColorsData as ColorsDataModule
export ColorsDataModule


# Java field initializers run after the base initializer
proc initFieldsColorsView(this: ColorsView) =
    this.commonPhoneStrings = CommonPhoneStrings.getInstance()
    this.HEXRADIX = 16
    this.MAX = 255
    this.delta = 20
    discard

proc initColorsView*(this: ColorsView) =
        this.initFieldsColorsView()
        discard

proc newColorsView*(): ColorsView =
    result = jnewNamed(ColorsView(), "org.allbinary.logic.visual.dhtml.style.color.ColorsView")
    initColorsView(result)

method getColorNode*(this: ColorsView, document: Document, redIndex: int32, greenIndex: int32, blueIndex: int32): Node {.base, discardable.} =
        var hexColorStringBuffer: StringMaker = newStringMaker()
        if redIndex < this.HEXRADIX:
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
        hexColorStringBuffer.append(Integer.toString(redIndex, this.HEXRADIX))
        if greenIndex < this.HEXRADIX:
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
        hexColorStringBuffer.append(Integer.toString(greenIndex, this.HEXRADIX))
        if blueIndex < this.HEXRADIX:
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
        hexColorStringBuffer.append(Integer.toString(blueIndex, this.HEXRADIX))
        var colorNode: Node = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, hexColorStringBuffer.toString())
        return colorNode

method toXmlNode*(this: ColorsView, document: Document): Node {.discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, ColorsData.getInstance().NAME, "RGB Colors In Hex")
        var blackNode: Node = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "000000")
        node.appendChild(blackNode)
        block:
            var index: int32 = 0
            while index < this.MAX:
                defer: index = index +% this.delta
                var hexColorStringBuffer: StringMaker = newStringMaker()
                if index < this.HEXRADIX:
                    hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
                hexColorStringBuffer.append(Integer.toString(index, this.HEXRADIX))
                if index < this.HEXRADIX:
                    hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
                hexColorStringBuffer.append(Integer.toString(index, this.HEXRADIX))
                if index < this.HEXRADIX:
                    hexColorStringBuffer.append(this.commonPhoneStrings.ZERO)
                hexColorStringBuffer.append(Integer.toString(index, this.HEXRADIX))
                var colorNode: Node = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, hexColorStringBuffer.toString())
                node.appendChild(colorNode)
        var whiteNode: Node = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "FFFFFF")
        node.appendChild(whiteNode)
        block:
            var blueIndex: int32 = this.MAX div 2
            while blueIndex < this.MAX:
                defer: blueIndex = blueIndex +% this.delta
                block:
                    var greenIndex: int32 = 0
                    while greenIndex < this.MAX div 2:
                        defer: greenIndex = greenIndex +% this.delta
                        block:
                            var redIndex: int32 = 0
                            while redIndex < this.MAX div 2:
                                defer: redIndex = redIndex +% this.delta
                                node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex))
        block:
            var redIndex: int32 = this.MAX div 2
            while redIndex < this.MAX:
                defer: redIndex = redIndex +% this.delta
                block:
                    var greenIndex: int32 = 0
                    while greenIndex < this.MAX div 2:
                        defer: greenIndex = greenIndex +% this.delta
                        block:
                            var blueIndex: int32 = 0
                            while blueIndex < this.MAX div 2:
                                defer: blueIndex = blueIndex +% this.delta
                                node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex))
        block:
            var greenIndex: int32 = this.MAX div 2
            while greenIndex < this.MAX:
                defer: greenIndex = greenIndex +% this.delta
                block:
                    var redIndex: int32 = 0
                    while redIndex < this.MAX div 2:
                        defer: redIndex = redIndex +% this.delta
                        block:
                            var blueIndex: int32 = 0
                            while blueIndex < this.MAX div 2:
                                defer: blueIndex = blueIndex +% this.delta
                                node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex))
        block:
            var greenIndex: int32 = 0
            while greenIndex < this.MAX:
                defer: greenIndex = greenIndex +% (2 *% this.delta)
                block:
                    var redIndex: int32 = 0
                    while redIndex < this.MAX:
                        defer: redIndex = redIndex +% (2 *% this.delta)
                        block:
                            var blueIndex: int32 = 0
                            while blueIndex < this.MAX:
                                defer: blueIndex = blueIndex +% (2 *% this.delta)
                                node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex))
        return node

