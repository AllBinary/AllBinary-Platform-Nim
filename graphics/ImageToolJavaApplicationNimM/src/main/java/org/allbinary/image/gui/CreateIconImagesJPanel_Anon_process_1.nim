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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule
import org/allbinary/image/gui/CreateIconImagesJPanel as CreateIconImagesJPanelModule
export CreateIconImagesJPanelModule

type
    CreateIconImagesJPanel_Anon_process_1* = ref object of JThread
        jouter*: CreateIconImagesJPanel

proc newCreateIconImagesJPanel_Anon_process_1*(jouter: CreateIconImagesJPanel): CreateIconImagesJPanel_Anon_process_1
proc initCreateIconImagesJPanel_Anon_process_1*(this: CreateIconImagesJPanel_Anon_process_1, jouter: CreateIconImagesJPanel)
method run*(this: CreateIconImagesJPanel_Anon_process_1)

import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/image/gui/CreateIconImagesJPanel as CreateIconImagesJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsCreateIconImagesJPanel_Anon_process_1(this: CreateIconImagesJPanel_Anon_process_1) =
    
    discard

proc initCreateIconImagesJPanel_Anon_process_1*(this: CreateIconImagesJPanel_Anon_process_1, jouter: CreateIconImagesJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsCreateIconImagesJPanel_Anon_process_1()
        this.jouter = jouter

proc newCreateIconImagesJPanel_Anon_process_1*(jouter: CreateIconImagesJPanel): CreateIconImagesJPanel_Anon_process_1 =
    result = jnewNamed(CreateIconImagesJPanel_Anon_process_1(), "org.allbinary.image.gui.CreateIconImagesJPanel_Anon_process_1")
    initCreateIconImagesJPanel_Anon_process_1(result, jouter)

method run*(this: CreateIconImagesJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let imageUtil: ImageUtil = ImageUtil.getInstance()
            let stringMaker: StringMaker = newStringMaker()
            let imageProcessorInput: ImageProcessorInput = this.jouter.getImageProcessorInput()
            let files: JArray[JFile] = imageProcessorInput.getFiles()
            let iconWidthList: BasicArrayList = newBasicArrayListD()
            let iconHeightList: BasicArrayList = newBasicArrayListD()
            iconWidthList.add(864)
            iconHeightList.add(864)
            let ANDROID: string = "android-icon-"
            let IOS: string = "ios-icon-"
            let size: int32 = iconWidthList.size()
            var width: int32 = 0
            var height: int32 = 0
            block:
                var index2: int32 = 0
                while index2 < size:
                    defer: index2 = index2 +% 1
                    width = (jUnboxInteger(iconWidthList.get(index2))).intValue()
                    height = (jUnboxInteger(iconHeightList.get(index2))).intValue()
                    var generatedBufferedImageArray: JArray[BufferedImage] = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true)
                    let imagePersistanceUtil: ImagePersistanceUtil = ImagePersistanceUtil.getInstance()
                    block:
                        var index: int32 = 0
                        while index < generatedBufferedImageArray.length:
                            defer: index = index +% 1
                            let filePath: string = files[index].getAbsolutePath()
                            let endIndex: int32 = jLastIndexOf(filePath, uint16(ord('\\')))
                            let path: string = jSubstring(filePath, 0, endIndex +% 1)
                            stringMaker.delete(0, stringMaker.length())
                            stringMaker.append(path).append(ANDROID).appendint(width).append(CanvasStrings.getInstance().U_PNG)
                            var newFilePath: string = stringMaker.toString()
                            imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index])
                            stringMaker.delete(0, stringMaker.length())
                            stringMaker.append(path).append(IOS).appendint(width).append(CanvasStrings.getInstance().U_PNG)
                            newFilePath = stringMaker.toString()
                            imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index])
            this.jouter.getParent().repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newCreateIconImagesJPanel_Anon_process_1Hook1):
    newCreateIconImagesJPanel_Anon_process_1Hook1 = proc (jouter: CreateIconImagesJPanel): JThread = newCreateIconImagesJPanel_Anon_process_1(jouter)

