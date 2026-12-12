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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/RenderedImage as RenderedImageModule
export RenderedImageModule
import java/io/File as FileModule
export FileModule
import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelModule
export RotationSpriteImageJPanelModule

type
    RotationSpriteImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: RotationSpriteImageJPanel

proc newRotationSpriteImageJPanel_Anon_process_1*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_process_1
proc initRotationSpriteImageJPanel_Anon_process_1*(this: RotationSpriteImageJPanel_Anon_process_1, jouter: RotationSpriteImageJPanel)
method run*(this: RotationSpriteImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageJ2SERotationUtil as ImageJ2SERotationUtilModule
export ImageJ2SERotationUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationSpriteImageJPanel_Anon_process_1(this: RotationSpriteImageJPanel_Anon_process_1) =
    
    discard

proc initRotationSpriteImageJPanel_Anon_process_1*(this: RotationSpriteImageJPanel_Anon_process_1, jouter: RotationSpriteImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsRotationSpriteImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newRotationSpriteImageJPanel_Anon_process_1*(jouter: RotationSpriteImageJPanel): RotationSpriteImageJPanel_Anon_process_1 =
    result = jnewNamed(RotationSpriteImageJPanel_Anon_process_1(), "org.allbinary.image.gui.RotationSpriteImageJPanel_Anon_process_1")
    initRotationSpriteImageJPanel_Anon_process_1(result, jouter)

method run*(this: RotationSpriteImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var generatedBufferedImageArray: JArray[BufferedImage] = nil
            var imageProcessorInput: ImageProcessorInput = this.jouter.getImageProcessorInput()
            var bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
            block:
                var index: int32 = 0
                while index < bufferedImageArray.length:
                    defer: index = index +% 1
                    var totalFrames: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.totalFramesJComboBox.getSelectedItem())))
                    var totalAngle: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.totalAngleJComboBox.getSelectedItem())))
                    generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance().getRotatedImages(bufferedImageArray[index], totalFrames, totalAngle)
                    this.jouter.jresult = ImageJ2SERotationUtil.getInstance().createSpriteImage(generatedBufferedImageArray)
                    this.jouter.getParent().repaint()
                    var file: JFile = imageProcessorInput.getFiles()[index]
                    if (not this.jouter.writeOverOriginalJCheckBox.isSelected()):
                        var filePath: string = file.getAbsolutePath()
                        let extensionIndex: int32 = jIndexOf(filePath, this.jouter.imageStrings.PNG_EXTENSION)
                        filePath = newStringMaker().append(jSubstring(filePath, 0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).append("sprite").append(this.jouter.imageStrings.PNG_EXTENSION).toString()
                        logUtil.putF(jstr("New File Path: ") & jstr(filePath), this, this.jouter.commonStrings.RUN)
                        file = newJFile(filePath)
                    var isWritten: bool = ImageIO.write(RenderedImage(JObject(this.jouter.jresult)), this.jouter.imageStrings.PNG, file)
                    logUtil.putF(jstr(jstr(jstr("File: ") & jstr(file)) & jstr(" Wrote: ")) & jstr(isWritten), this, this.jouter.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newRotationSpriteImageJPanel_Anon_process_1Hook1):
    newRotationSpriteImageJPanel_Anon_process_1Hook1 = proc (jouter: RotationSpriteImageJPanel): JThread = newRotationSpriteImageJPanel_Anon_process_1(jouter)

