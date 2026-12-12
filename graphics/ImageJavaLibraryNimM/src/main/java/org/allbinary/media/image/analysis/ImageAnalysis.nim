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
# package org.allbinary.media.image.analysis

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/analysis/ImageAnalysisResults as ImageAnalysisResultsModule
export ImageAnalysisResultsModule
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule
import org/allbinary/media/image/analysis/Color as ColorModule
export ColorModule
import org/allbinary/media/image/analysis/ImageColorResults as ImageColorResultsModule
export ImageColorResultsModule

type
    ImageAnalysis* = ref object of JObject
        logUtil*: LogUtil

proc newImageAnalysis*(): ImageAnalysis
proc initImageAnalysis*(this: ImageAnalysis)
proc getInstance*(t: typedesc[ImageAnalysis]): ImageAnalysis {.discardable.}
method process*(this: ImageAnalysis, bufferedImageArray: JArray[BufferedImage], colorRangeInterface: ColorRangeInterface): JArray[ImageAnalysisResults] {.base, discardable.}
proc process*(t: typedesc[ImageAnalysis], bufferedImage: BufferedImage, colorRangeInterface: ColorRangeInterface): ImageAnalysisResults {.discardable.}
proc processColorRangeResults*(t: typedesc[ImageAnalysis], imageAnalysisResults: ImageAnalysisResults, colorRangeInterface: ColorRangeInterface, color: Color)
proc processImageColorResults*(t: typedesc[ImageAnalysis], imageColorResults: ImageColorResults, colorRangeInterface: ColorRangeInterface, color: Color)

import org/allbinary/graphics/color/ColorCacheFactory as ColorCacheFactoryModule
export ColorCacheFactoryModule
import org/allbinary/graphics/color/ColorCacheable as ColorCacheableModule
export ColorCacheableModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/analysis/ColorAverage as ColorAverageModule
export ColorAverageModule

var ImageAnalysis_instanceValue: ImageAnalysis
var ImageAnalysis_instanceSet = false
var ImageAnalysis_instanceFailed = false
proc instance*(t: typedesc[ImageAnalysis]): ImageAnalysis =
    if not ImageAnalysis_instanceSet:
        ImageAnalysis_instanceSet = true
        try:
            ImageAnalysis_instanceValue = newImageAnalysis()
        except JException:
            ImageAnalysis_instanceFailed = true
            raise
    elif ImageAnalysis_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageAnalysis")
    ImageAnalysis_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageAnalysis(this: ImageAnalysis) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageAnalysis]): ImageAnalysis {.discardable.} =
        return ImageAnalysis.instance

proc initImageAnalysis*(this: ImageAnalysis) =
        this.initFieldsImageAnalysis()
        discard

proc newImageAnalysis*(): ImageAnalysis =
    result = jnewNamed(ImageAnalysis(), "org.allbinary.media.image.analysis.ImageAnalysis")
    initImageAnalysis(result)

method process*(this: ImageAnalysis, bufferedImageArray: JArray[BufferedImage], colorRangeInterface: ColorRangeInterface): JArray[ImageAnalysisResults] {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(colorRangeInterface.toString()), this, commonStrings.PROCESS)
        var imageAnalysisResultsArray: JArray[ImageAnalysisResults] = newJArray[ImageAnalysisResults](bufferedImageArray.length, default(ImageAnalysisResults))
        block:
            var index: int32 = 0
            while index < bufferedImageArray.length:
                defer: index = index +% 1
                imageAnalysisResultsArray[index] = ImageAnalysis.process(bufferedImageArray[index], colorRangeInterface)
        return imageAnalysisResultsArray

proc process*(t: typedesc[ImageAnalysis], bufferedImage: BufferedImage, colorRangeInterface: ColorRangeInterface): ImageAnalysisResults {.discardable.} =
        var imageAnalysisResults: ImageAnalysisResults = newImageAnalysisResults()
        var redTotal: int64 = 0'i64
        var greenTotal: int64 = 0'i64
        var blueTotal: int64 = 0'i64
        block:
            var indexY: int32 = 0
            while indexY < bufferedImage.getHeight():
                defer: indexY = indexY +% 1
                block:
                    var indexX: int32 = 0
                    while indexX < bufferedImage.getWidth():
                        defer: indexX = indexX +% 1
                        var keyInteger: int32 = jUnboxInteger(jValueOfInt(bufferedImage.getRGB(indexX, indexY)))
                        var colorCacheable: ColorCacheable = ColorCacheable(JObject(ColorCacheFactory.getInstance().get(keyInteger)))
                        var color: Color = colorCacheable.getColor()
                        ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color)
                        ImageAnalysis.processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color)
                        redTotal = redTotal +% color.getRed()
                        greenTotal = greenTotal +% color.getGreen()
                        blueTotal = blueTotal +% color.getBlue()
        var totalPixels: int64 = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked()
        let colorAverage: ColorAverage = imageAnalysisResults.getImageColorResults().getColorAverage()
        colorAverage.setAvgRed(float32(redTotal) / float32(float32(totalPixels)))
        colorAverage.setAvgGreen(float32(greenTotal) / float32(float32(totalPixels)))
        colorAverage.setAvgBlue(float32(blueTotal) / float32(float32(totalPixels)))
        return imageAnalysisResults

proc processColorRangeResults*(t: typedesc[ImageAnalysis], imageAnalysisResults: ImageAnalysisResults, colorRangeInterface: ColorRangeInterface, color: Color) =
        if colorRangeInterface.isInRange(color):
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked()
            discard
        else:
            discard
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked()

proc processImageColorResults*(t: typedesc[ImageAnalysis], imageColorResults: ImageColorResults, colorRangeInterface: ColorRangeInterface, color: Color) =
        if color.getRed() < imageColorResults.getColorRange().getMinRed():
            imageColorResults.getColorRange().setMinRed(color.getRed())
        if color.getGreen() < imageColorResults.getColorRange().getMinGreen():
            imageColorResults.getColorRange().setMinGreen(color.getGreen())
        if color.getBlue() < imageColorResults.getColorRange().getMinBlue():
            imageColorResults.getColorRange().setMinBlue(color.getBlue())
        if color.getRed() > imageColorResults.getColorRange().getMaxRed():
            imageColorResults.getColorRange().setMaxRed(color.getRed())
        if color.getGreen() > imageColorResults.getColorRange().getMaxGreen():
            imageColorResults.getColorRange().setMaxGreen(color.getGreen())
        if color.getBlue() > imageColorResults.getColorRange().getMaxBlue():
            imageColorResults.getColorRange().setMaxBlue(color.getBlue())

when defined(jStaticCheck):
    proc jStaticCheckImageAnalysis() {.used.} =
        discard ImageAnalysis.getInstance()
        discard ImageAnalysis.process(default(BufferedImage), default(ColorRangeInterface))
        ImageAnalysis.processColorRangeResults(default(ImageAnalysisResults), default(ColorRangeInterface), default(Color))
        ImageAnalysis.processImageColorResults(default(ImageColorResults), default(ColorRangeInterface), default(Color))
        discard ImageAnalysis.instance


when defined(jClinits):
    proc jclinitImageAnalysis*() =
        discard ImageAnalysis.instance


