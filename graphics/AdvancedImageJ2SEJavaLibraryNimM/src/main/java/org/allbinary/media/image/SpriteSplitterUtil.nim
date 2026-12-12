#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessedVisitor as ImageProcessedVisitorModule
export ImageProcessedVisitorModule

type
    SpriteSplitterUtil* = ref object of JObject
        logUtil*: LogUtil
        commonSeps*: CommonSeps
        commonStrings*: CommonStrings
        ANIMATIONS_LABELS*: JArray[string]
        DIRECTIONAL_ANIMATIONS*: string
        HORIZONTAL_ANIMATIONS*: string
        HORIZONTAL_SPRITE*: string
        ROW_NAME*: JArray[string]
        U_ROW*: string

proc newSpriteSplitterUtil*(): SpriteSplitterUtil
proc getInstance*(t: typedesc[SpriteSplitterUtil]): SpriteSplitterUtil {.discardable.}
method process*(this: SpriteSplitterUtil, imageProcessorInput: ImageProcessorInput, totalFrames: int32, totalAnimations: int32, widthReduction: int32, heightReduction: int32, increaseWidth: int32, increaseHeight: int32, spriteType: string, visitor: ImageProcessedVisitor) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/ImageUnifierProperties as ImageUnifierPropertiesModule
export ImageUnifierPropertiesModule
import org/allbinary/media/image/ImageUnifierCell as ImageUnifierCellModule
export ImageUnifierCellModule
import org/allbinary/media/image/ImageUnifierUtil as ImageUnifierUtilModule
export ImageUnifierUtilModule

var SpriteSplitterUtil_instanceValue: SpriteSplitterUtil
var SpriteSplitterUtil_instanceSet = false
var SpriteSplitterUtil_instanceFailed = false
proc instance*(t: typedesc[SpriteSplitterUtil]): SpriteSplitterUtil =
    if not SpriteSplitterUtil_instanceSet:
        SpriteSplitterUtil_instanceSet = true
        try:
            SpriteSplitterUtil_instanceValue = newSpriteSplitterUtil()
        except JException:
            SpriteSplitterUtil_instanceFailed = true
            raise
    elif SpriteSplitterUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpriteSplitterUtil")
    SpriteSplitterUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSpriteSplitterUtil(this: SpriteSplitterUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.ANIMATIONS_LABELS = newJArrayFrom[string](["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"])
    this.DIRECTIONAL_ANIMATIONS = "Directional DLRU"
    this.HORIZONTAL_ANIMATIONS = "Horizontal Animations"
    this.HORIZONTAL_SPRITE = "Horizontal A=R=Y F=C=X"
    this.ROW_NAME = newJArrayFrom[string](["idle", "walk", "attack", "defeat"])
    this.U_ROW = "_row"
    discard

proc initSpriteSplitterUtil*(this: SpriteSplitterUtil) =
    this.initFieldsSpriteSplitterUtil()

proc newSpriteSplitterUtil*(): SpriteSplitterUtil =
    result = jnewNamed(SpriteSplitterUtil(), "org.allbinary.media.image.SpriteSplitterUtil")
    initSpriteSplitterUtil(result)

proc getInstance*(t: typedesc[SpriteSplitterUtil]): SpriteSplitterUtil {.discardable.} =
        return SpriteSplitterUtil.instance

method process*(this: SpriteSplitterUtil, imageProcessorInput: ImageProcessorInput, totalFrames: int32, totalAnimations: int32, widthReduction: int32, heightReduction: int32, increaseWidth: int32, increaseHeight: int32, spriteType: string, visitor: ImageProcessedVisitor) {.base.} =
        var bufferedImage: BufferedImage = nil
        var generatedBufferedImageArray: JArray[JArray[BufferedImage]] = nil
        let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
        block:
            var index: int32 = 0
            while index < bufferedImageArray.length:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                this.logUtil.putF(spriteType, this, this.commonStrings.RUN)
                if spriteType == this.HORIZONTAL_SPRITE:
                    let cellHeight: int32 = bufferedImage.getHeight() div totalAnimations
                    let cellWidth: int32 = bufferedImage.getWidth() div totalFrames
                    let columns: int32 = totalFrames
                    let rows: int32 = totalAnimations
                    generatedBufferedImageArray = newJArrayOf[JArray[BufferedImage]](rows, proc (): JArray[BufferedImage] = newJArray[BufferedImage](columns, default(BufferedImage)))
                    this.logUtil.putF(jstr(jstr(jstr("Processing Individual Cells columns: ") & jstr(columns)) & jstr(" rows: ")) & jstr(rows), this, this.commonStrings.RUN)
                    this.logUtil.putF(jstr(jstr(jstr("Processing Individual Cells cellHeight: ") & jstr(cellHeight)) & jstr(" cellWidth: ")) & jstr(cellWidth), this, this.commonStrings.RUN)
                    let imageUtil: ImageUtil = ImageUtil.getInstance()
                    var nameEnding: string = ""
                    var x: int32 = 0
                    var y: int32 = 0
                    block:
                        var index2: int32 = 0
                        while index2 < rows:
                            defer: index2 = index2 +% 1
                            y = cellHeight *% index2
                            block:
                                var index3: int32 = 0
                                while index3 < columns:
                                    defer: index3 = index3 +% 1
                                    x = cellWidth *% index3
                                    generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x +% widthReduction, y +% heightReduction, cellWidth -% (widthReduction *% 2), cellHeight -% (heightReduction *% 2))
                                    if increaseWidth != 0 or increaseHeight != 0:
                                        generatedBufferedImageArray[index2][index3] = imageUtil.createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth +% increaseWidth, cellHeight +% increaseHeight, false, true)
                                    nameEnding = newStringMaker().appendint(index2).append(this.commonSeps.UNDERSCORE).appendint(index3).toString()
                                    visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index)
                    this.logUtil.putF("Processing Rows from Cells", this, this.commonStrings.RUN)
                    let imageUnifierProperties: ImageUnifierProperties = newImageUnifierProperties()
                    imageUnifierProperties.setRows(jValueOfInt(1))
                    imageUnifierProperties.setColumns(jValueOfInt(columns))
                    let imageUnifierCell: ImageUnifierCell = newImageUnifierCell(jValueOfInt(cellWidth -% (2 *% widthReduction)), jValueOfInt(cellHeight -% (2 *% heightReduction)))
                    imageUnifierProperties.setImageUnifierCell(imageUnifierCell)
                    block:
                        var index2: int32 = 0
                        while index2 < rows:
                            defer: index2 = index2 +% 1
                            y = cellHeight *% index2
                            let tempBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](columns, default(BufferedImage))
                            block:
                                var index3: int32 = 0
                                while index3 < columns:
                                    defer: index3 = index3 +% 1
                                    tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                                    nameEnding = newStringMaker().appendint(index2).append(this.commonSeps.UNDERSCORE).appendint(1).append(this.U_ROW).toString()
                            let generatedBufferedImage: BufferedImage = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties)
                            visitor.visit(generatedBufferedImage, nameEnding, index)
                elif spriteType == this.HORIZONTAL_ANIMATIONS:
                    discard
                elif spriteType == this.DIRECTIONAL_ANIMATIONS:
                    let totalFrames2: int32 = 4
                    let cellHeight: int32 = bufferedImage.getHeight() div totalFrames2
                    let cellWidth: int32 = bufferedImage.getWidth() div totalAnimations
                    let columns: int32 = totalAnimations
                    let rows: int32 = totalFrames2
                    generatedBufferedImageArray = newJArrayOf[JArray[BufferedImage]](rows, proc (): JArray[BufferedImage] = newJArray[BufferedImage](columns, default(BufferedImage)))
                    this.logUtil.putF("Processing Individual Cells for each Direction", this, this.commonStrings.RUN)
                    var nameEnding: string = ""
                    var x: int32 = 0
                    var y: int32 = 0
                    block:
                        var index2: int32 = 0
                        while index2 < rows:
                            defer: index2 = index2 +% 1
                            y = cellHeight *% index2
                            block:
                                var index3: int32 = 0
                                while index3 < columns:
                                    defer: index3 = index3 +% 1
                                    x = cellWidth *% index3
                                    generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x +% widthReduction, y +% heightReduction, cellWidth -% (widthReduction *% 2), cellHeight -% (heightReduction *% 2))
                                    if increaseWidth != 0 or increaseHeight != 0:
                                        generatedBufferedImageArray[index2][index3] = ImageUtil.getInstance().createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth +% increaseWidth, cellHeight +% increaseHeight, false, true)
                                    nameEnding = newStringMaker().append(this.commonStrings.DIRECTION_NAME[index2]).append(this.commonSeps.UNDERSCORE).appendint(index3).toString()
                                    visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index)
                    let imageUnifierProperties: ImageUnifierProperties = newImageUnifierProperties()
                    imageUnifierProperties.setRows(jValueOfInt(1))
                    imageUnifierProperties.setColumns(jValueOfInt(columns))
                    let imageUnifierCell: ImageUnifierCell = newImageUnifierCell(jValueOfInt(cellWidth -% (2 *% widthReduction)) +% increaseWidth, jValueOfInt(cellHeight -% (2 *% heightReduction) +% increaseHeight))
                    imageUnifierProperties.setImageUnifierCell(imageUnifierCell)
                    this.logUtil.putF("Processing Rows from Cells for each Direction", this, this.commonStrings.RUN)
                    block:
                        var index2: int32 = 0
                        while index2 < rows:
                            defer: index2 = index2 +% 1
                            y = cellHeight *% index2
                            let tempBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](columns, default(BufferedImage))
                            block:
                                var index3: int32 = 0
                                while index3 < columns:
                                    defer: index3 = index3 +% 1
                                    tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                                    nameEnding = newStringMaker().append(this.commonStrings.DIRECTION_NAME[index2]).append(this.commonSeps.UNDERSCORE).appendint(1).append(this.U_ROW).toString()
                            let generatedBufferedImage: BufferedImage = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties)
                            visitor.visit(generatedBufferedImage, nameEnding, index)

when defined(jStaticCheck):
    proc jStaticCheckSpriteSplitterUtil() {.used.} =
        discard SpriteSplitterUtil.getInstance()
        discard SpriteSplitterUtil.instance


when defined(jClinits):
    proc jclinitSpriteSplitterUtil*() =
        discard SpriteSplitterUtil.instance


