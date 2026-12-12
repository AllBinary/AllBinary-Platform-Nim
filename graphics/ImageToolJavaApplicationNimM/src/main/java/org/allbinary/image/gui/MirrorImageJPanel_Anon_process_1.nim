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
import java/lang/Thread as ThreadModule
export ThreadModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/RenderedImage as RenderedImageModule
export RenderedImageModule
import java/io/File as FileModule
export FileModule
import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelModule
export MirrorImageJPanelModule

type
    MirrorImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: MirrorImageJPanel

proc newMirrorImageJPanel_Anon_process_1*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_process_1
proc initMirrorImageJPanel_Anon_process_1*(this: MirrorImageJPanel_Anon_process_1, jouter: MirrorImageJPanel)
method run*(this: MirrorImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/MirrorImageUtil as MirrorImageUtilModule
export MirrorImageUtilModule
import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMirrorImageJPanel_Anon_process_1(this: MirrorImageJPanel_Anon_process_1) =
    
    discard

proc initMirrorImageJPanel_Anon_process_1*(this: MirrorImageJPanel_Anon_process_1, jouter: MirrorImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsMirrorImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newMirrorImageJPanel_Anon_process_1*(jouter: MirrorImageJPanel): MirrorImageJPanel_Anon_process_1 =
    result = jnewNamed(MirrorImageJPanel_Anon_process_1(), "org.allbinary.image.gui.MirrorImageJPanel_Anon_process_1")
    initMirrorImageJPanel_Anon_process_1(result, jouter)

method run*(this: MirrorImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let imageProcessorInput: ImageProcessorInput = this.jouter.getImageProcessorInput()
            let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
            block:
                var index: int32 = 0
                while index < bufferedImageArray.length:
                    defer: index = index +% 1
                    this.jouter.jresult = MirrorImageUtil.getInstance().getImage(bufferedImageArray[index], this.jouter.verticleJCheckBox.isSelected(), this.jouter.horizontalJCheckBox.isSelected())
                    var file: JFile = imageProcessorInput.getFiles()[index]
                    if this.jouter.writeOverOriginalJRadioButton.isSelected():
                        discard
                    elif this.jouter.renameJRadioButton.isSelected():
                        var filePath: string = file.getAbsolutePath()
                        var extensionIndex: int32 = jIndexOf(filePath, this.jouter.imageStrings.PNG_EXTENSION)
                        filePath = jstr(jstr(jSubstring(filePath, 0, extensionIndex)) & jstr("_mirror")) & jstr(this.jouter.imageStrings.PNG_EXTENSION)
                        logUtil.putF(jstr("Renamed File: ") & jstr(filePath), this, this.jouter.commonStrings.RUN)
                        file = newJFile(filePath)
                    var isWritten: bool = ImageIO.write(RenderedImage(JObject(this.jouter.jresult)), this.jouter.imageStrings.PNG, file)
                    logUtil.putF(jstr(jstr(jstr("File: ") & jstr(file)) & jstr(" Wrote: ")) & jstr(isWritten), this, this.jouter.commonStrings.RUN)
                    this.jouter.getParent().repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newMirrorImageJPanel_Anon_process_1Hook1):
    newMirrorImageJPanel_Anon_process_1Hook1 = proc (jouter: MirrorImageJPanel): JThread = newMirrorImageJPanel_Anon_process_1(jouter)

