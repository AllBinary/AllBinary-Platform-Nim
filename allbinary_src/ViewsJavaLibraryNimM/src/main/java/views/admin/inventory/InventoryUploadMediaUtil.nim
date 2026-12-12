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
# package views.admin.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/media/MediaData as MediaDataModule
export MediaDataModule
import org/allbinary/logic/visual/media/MediaUtil as MediaUtilModule
export MediaUtilModule

type
    InventoryUploadMediaUtil* = ref object of JObject
        logUtil*: LogUtil
        mediaUtil*: MediaUtil
        LARGEWIDTH*: int32
        LARGEHEIGHT*: int32
        MEDIUMWIDTH*: int32
        MEDIUMHEIGHT*: int32
        SMALLWIDTH*: int32
        SMALLHEIGHT*: int32
        SMALL*: string
        MEDIUM*: string
        LARGE*: string
        storeFrontInterface*: StoreFrontInterface
        itemInterface*: ItemInterface

proc newInventoryUploadMediaUtil*(storeFrontInterface: StoreFrontInterface, itemInterface: ItemInterface): InventoryUploadMediaUtil
proc initInventoryUploadMediaUtil*(this: InventoryUploadMediaUtil, storeFrontInterface: StoreFrontInterface, itemInterface: ItemInterface)
method saveFiles*(this: InventoryUploadMediaUtil, byteArray: JArray[int8], fileName: string, mediaData: MediaData): ItemInterface {.base, discardable.}
method setFileNames*(this: InventoryUploadMediaUtil, fileName: string) {.base.}

import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/file/upload/media/UploadMediaSingleton as UploadMediaSingletonModule
export UploadMediaSingletonModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/media/MediaTypeData as MediaTypeDataModule
export MediaTypeDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInventoryUploadMediaUtil(this: InventoryUploadMediaUtil) =
    this.logUtil = LogUtil.getInstance()
    this.mediaUtil = MediaUtil.getInstance()
    this.LARGEWIDTH = 1024
    this.LARGEHEIGHT = 1024
    this.MEDIUMWIDTH = 256
    this.MEDIUMHEIGHT = 256
    this.SMALLWIDTH = 128
    this.SMALLHEIGHT = 128
    this.SMALL = "Small"
    this.MEDIUM = "Medium"
    this.LARGE = "Large"
    
    
    discard

proc initInventoryUploadMediaUtil*(this: InventoryUploadMediaUtil, storeFrontInterface: StoreFrontInterface, itemInterface: ItemInterface) =
        this.initFieldsInventoryUploadMediaUtil()
        this.storeFrontInterface = storeFrontInterface
        this.itemInterface = itemInterface

proc newInventoryUploadMediaUtil*(storeFrontInterface: StoreFrontInterface, itemInterface: ItemInterface): InventoryUploadMediaUtil =
    result = jnewNamed(InventoryUploadMediaUtil(), "views.admin.inventory.InventoryUploadMediaUtil")
    initInventoryUploadMediaUtil(result, storeFrontInterface, itemInterface)

method saveFiles*(this: InventoryUploadMediaUtil, byteArray: JArray[int8], fileName: string, mediaData: MediaData): ItemInterface {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(jstr("Start FileName: ") & jstr(fileName), this, "saveFiles()")
        if StringValidationUtil.getInstance().isEmpty(fileName):
            raise newJException("Exception", "Image File Name Was Null")
        var fileUtil: FileUtil = FileUtil.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getWebappPath())
        stringBuffer.append(this.storeFrontInterface.getCurrentHostNamePath())
        stringBuffer.append(this.itemInterface.getCategory())
        var fullPath: string = stringBuffer.toString()
        var imageDirectoryFile: AbFile = AbFile.createAbFile(fullPath)
        if (not imageDirectoryFile.isDirectory()):
            raise newJException("Exception", "Unable to save file to non existant directory")
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
        stringBuffer.append(mediaData.getName())
        var originalImageFile: AbFile = AbFile.createAbFile(stringBuffer.toString())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(jstr("Saving Original Image: ") & jstr(originalImageFile), this, "saveFiles()")
        originalImageFile.createNewFile()
        fileUtil.write(newByteArrayInputStream(byteArray), originalImageFile)
        var uploadMedia: UploadMediaSingleton = UploadMediaSingleton.getInstance()
        var isMediaSupported: bool = uploadMedia.isWriterSupported(mediaData.getName()) or uploadMedia.isReaderSupported(mediaData.getName())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append("Is Image Type: ")
            stringBuffer.append(mediaData.getName())
            stringBuffer.append(" supported: ")
            stringBuffer.appendboolean(isMediaSupported)
            this.logUtil.putF(stringBuffer.toString(), this, "saveFiles()")
        var defaultMediaData: MediaData = MediaData.getDefault()
        this.setFileNames(fileName)
        if isMediaSupported:
            var isMediaResizable: bool = uploadMedia.isWriterMedia(mediaData.getName(), MediaTypeData.getInstance().RESIZABLE_MEDIA)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("Is ")
                stringBuffer.append(mediaData.toString())
                stringBuffer.append(" Image Resize Supported:")
                stringBuffer.appendboolean(uploadMedia.isSupported(mediaData.getName()))
                stringBuffer.append(" WriterMedia: ")
                stringBuffer.appendboolean(isMediaResizable)
                this.logUtil.putF(stringBuffer.toString(), this, "saveFiles()")
            if isMediaResizable:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                    this.logUtil.putF(jstr("Saving Small Image: ") & jstr(this.itemInterface.getSmallImage()), this, "saveFiles()")
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getSmallImage(), fullPath, mediaData, this.SMALLWIDTH, this.SMALLHEIGHT)
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getMediumImage(), fullPath, mediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT)
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getLargeImage(), fullPath, mediaData, this.LARGEWIDTH, this.LARGEHEIGHT)
                discard
            else:
                var isConvertable: bool = mediaData.isConvertableTo(defaultMediaData)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Converting: ")
                    stringBuffer.append(defaultMediaData.getName())
                    stringBuffer.append(" into ")
                    stringBuffer.append(mediaData.getName())
                    stringBuffer.append(" if Convertable is it: ")
                    stringBuffer.appendboolean(isConvertable)
                    this.logUtil.putF(stringBuffer.toString(), this, "saveFiles()")
                if isConvertable:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                        this.logUtil.putF(jstr("Saving Small Image: ") & jstr(this.itemInterface.getSmallImage()), this, "saveFiles()")
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getSmallImage(), fullPath, defaultMediaData, this.SMALLWIDTH, this.SMALLHEIGHT)
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getMediumImage(), fullPath, defaultMediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT)
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getLargeImage(), fullPath, defaultMediaData, this.LARGEWIDTH, this.LARGEHEIGHT)
                    discard
                else:
                    var smallImageFile: AbFile = AbFile.createAbFile(this.itemInterface.getSmallImage())
                    smallImageFile.createNewFile()
                    fileUtil.write(newByteArrayInputStream(byteArray), smallImageFile)
                    var mediumImageFile: AbFile = AbFile.createAbFile(this.itemInterface.getMediumImage())
                    smallImageFile.createNewFile()
                    fileUtil.write(newByteArrayInputStream(byteArray), mediumImageFile)
                    var largeImageFile: AbFile = AbFile.createAbFile(this.itemInterface.getSmallImage())
                    largeImageFile.createNewFile()
                    fileUtil.write(newByteArrayInputStream(byteArray), largeImageFile)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.END, this, "saveFiles()")
        return this.itemInterface

method setFileNames*(this: InventoryUploadMediaUtil, fileName: string) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.itemInterface.getId())
        stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
        stringBuffer.append(MediaData.getDefault().getName())
        var END: string = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(this.SMALL)
        stringBuffer.append(END)
        var newImageFileName: string = stringBuffer.toString()
        this.itemInterface.setSmallImage(newImageFileName)
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(this.MEDIUM)
        stringBuffer.append(END)
        newImageFileName = stringBuffer.toString()
        this.itemInterface.setMediumImage(newImageFileName)
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(fileName)
        stringBuffer.append(this.LARGE)
        stringBuffer.append(END)
        newImageFileName = stringBuffer.toString()
        this.itemInterface.setLargeImage(newImageFileName)

