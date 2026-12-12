# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/RenderedImage as RenderedImageModule
export RenderedImageModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/visual/media/MediaData as MediaDataModule
export MediaDataModule

#import com.sun.imageio.plugins.common.ImageUtil;
type
    MediaUtil* = ref object of JObject
        logUtil*: LogUtil

proc newMediaUtil*(): MediaUtil
proc initMediaUtil*(this: MediaUtil)
proc getInstance*(t: typedesc[MediaUtil]): MediaUtil {.discardable.}
method saveImageFile*(this: MediaUtil, originalImageFile: AbFile, newImageFileName: string, category: string, mediaData: MediaData, newWidth: int32, newHeight: int32) {.base.}
proc getImageBufferPropertyHashMap*(t: typedesc[MediaUtil], bufferedImage: BufferedImage): HashMap {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/visual/media/ImageIOUtil as ImageIOUtilModule
export ImageIOUtilModule

var MediaUtil_instanceValue: MediaUtil
var MediaUtil_instanceSet = false
var MediaUtil_instanceFailed = false
proc instance*(t: typedesc[MediaUtil]): MediaUtil =
    if not MediaUtil_instanceSet:
        MediaUtil_instanceSet = true
        try:
            MediaUtil_instanceValue = newMediaUtil()
        except JException:
            MediaUtil_instanceFailed = true
            raise
    elif MediaUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MediaUtil")
    MediaUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsMediaUtil(this: MediaUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[MediaUtil]): MediaUtil {.discardable.} =
        return MediaUtil.instance

proc initMediaUtil*(this: MediaUtil) =
        this.initFieldsMediaUtil()
        discard

proc newMediaUtil*(): MediaUtil =
    result = jnewNamed(MediaUtil(), "org.allbinary.logic.visual.media.MediaUtil")
    initMediaUtil(result)

method saveImageFile*(this: MediaUtil, originalImageFile: AbFile, newImageFileName: string, category: string, mediaData: MediaData, newWidth: int32, newHeight: int32) {.base.} =
        if (jIsNil(originalImageFile)) or (not originalImageFile.isFile()):
            raise newJException("Exception", "Original Image File Does Not Exist.")
        var bufferedImage: BufferedImage = ImageIOUtil.read(originalImageFile)
        if (jIsNil(bufferedImage)):
            raise newJException("Exception", "Unable to find ImageReader for this file.")
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var hashMap: HashMap = this.getImageBufferPropertyHashMap(bufferedImage)
            this.logUtil.putF(jstr("Image Properties: ") & jstr(hashMap.toString()), this, "saveImageFile()")
        let imageFile: AbFile = AbFile.createAbFile(jstr(category) & jstr(newImageFileName))
        imageFile.createNewFile()
        let imageUtil: ImageUtil = ImageUtil.getInstance()
        var newBufferedImage: BufferedImage = imageUtil.createBufferedImageForSave(bufferedImage, newWidth, newHeight)
        var isWritten: bool = ImageIOUtil.write(RenderedImage(JObject(newBufferedImage)), mediaData.getName(), imageFile)
        if (not isWritten):
            raise newJException("Exception", "Unable to write.")
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            let commonLabels: CommonLabels = CommonLabels.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Get Path: ")
            stringBuffer.append(originalImageFile.getPath())
            stringBuffer.append("\nNewImageFileName: ")
            stringBuffer.append(newImageFileName)
            stringBuffer.append("\nCategory: ")
            stringBuffer.append(category)
            stringBuffer.append("\nSave File Type: ")
            stringBuffer.append(mediaData.getName())
            stringBuffer.append("\nNew").append(commonLabels.WIDTH_LABEL)
            stringBuffer.appendint(newWidth)
            stringBuffer.append("\nNew").append(commonLabels.HEIGHT_LABEL)
            stringBuffer.appendint(newHeight)
            stringBuffer.append("\nFile Length: ")
            stringBuffer.appendlong(int64(originalImageFile.length()))
            stringBuffer.append("\nNew File Length: ")
            stringBuffer.appendlong(int64(imageFile.length()))
            this.logUtil.putF(stringBuffer.toString(), this, "saveImageFile()")

proc getImageBufferPropertyHashMap*(t: typedesc[MediaUtil], bufferedImage: BufferedImage): HashMap {.discardable.} =
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let propertyStringArray: JArray[string] = bufferedImage.getPropertyNames()
        if (not jIsNil(propertyStringArray)):
            block:
                var index: int32 = 0
                while index < propertyStringArray.length:
                    defer: index = index +% 1
                    var propertyObject: JObject = bufferedImage.getProperty(propertyStringArray[index])
                    hashMap.put(propertyStringArray[index], propertyObject.toString())
        return hashMap

when defined(jStaticCheck):
    proc jStaticCheckMediaUtil() {.used.} =
        discard MediaUtil.getInstance()
        discard MediaUtil.getImageBufferPropertyHashMap(default(BufferedImage))
        discard MediaUtil.instance


when defined(jClinits):
    proc jclinitMediaUtil*() =
        discard MediaUtil.instance


