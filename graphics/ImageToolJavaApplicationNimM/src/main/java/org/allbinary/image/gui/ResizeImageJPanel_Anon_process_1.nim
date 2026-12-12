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
import java/lang/System as SystemModule
export SystemModule
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Float as FloatModule
export FloatModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/Raster as RasterModule
export RasterModule
import java/io/File as FileModule
export FileModule
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelModule
export ResizeImageJPanelModule

type
    ResizeImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: ResizeImageJPanel

proc newResizeImageJPanel_Anon_process_1*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_process_1
proc initResizeImageJPanel_Anon_process_1*(this: ResizeImageJPanel_Anon_process_1, jouter: ResizeImageJPanel)
method run*(this: ResizeImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsResizeImageJPanel_Anon_process_1(this: ResizeImageJPanel_Anon_process_1) =
    
    discard

proc initResizeImageJPanel_Anon_process_1*(this: ResizeImageJPanel_Anon_process_1, jouter: ResizeImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsResizeImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newResizeImageJPanel_Anon_process_1*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_process_1 =
    result = jnewNamed(ResizeImageJPanel_Anon_process_1(), "org.allbinary.image.gui.ResizeImageJPanel_Anon_process_1")
    initResizeImageJPanel_Anon_process_1(result, jouter)

method run*(this: ResizeImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let imageUtil: ImageUtil = ImageUtil.getInstance()
            let percent: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.jComboBox1.getSelectedItem())))
            let percentAsFloat: float32 = jUnboxFloat(jParseDouble(this.jouter.floatPercentJTextField.getText()))
            let imageProcessorInput: ImageProcessorInput = this.jouter.getImageProcessorInput()
            let files: JArray[JFile] = imageProcessorInput.getFiles()
            var generatedBufferedImageArray: JArray[BufferedImage] = nil
            if percentAsFloat.intValue() != -1:
                generatedBufferedImageArray = imageUtil.createBufferedImage2(imageProcessorInput.getBufferedImageArray(), percentAsFloat, true)
                discard
            elif percent.intValue() != -1:
                generatedBufferedImageArray = imageUtil.createBufferedImageForResize(imageProcessorInput.getBufferedImageArray(), percent, true)
                discard
            else:
                let width: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.jTextField1.getText())))
                let height: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.jTextField2.getText())))
                generatedBufferedImageArray = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true)
            let araster: Raster = generatedBufferedImageArray[0].getAlphaRaster()
            if (jIsNil(araster)):
                echo jstr("No Alpha Channel In Result")
                discard
            else:
                echo jstr("Found Alpha Channel In Result")
            let imagePersistanceUtil: ImagePersistanceUtil = ImagePersistanceUtil.getInstance()
            block:
                var index: int32 = 0
                while index < generatedBufferedImageArray.length:
                    defer: index = index +% 1
                    imagePersistanceUtil.saveWithBatik(FileWrapperUtil.wrapFile(files[index]), generatedBufferedImageArray[index])
            this.jouter.getParent().repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newResizeImageJPanel_Anon_process_1Hook1):
    newResizeImageJPanel_Anon_process_1Hook1 = proc (jouter: ResizeImageJPanel): JThread = newResizeImageJPanel_Anon_process_1(jouter)

