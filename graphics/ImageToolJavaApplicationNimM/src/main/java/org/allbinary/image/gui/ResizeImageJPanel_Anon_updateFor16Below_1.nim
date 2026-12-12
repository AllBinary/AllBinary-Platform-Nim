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
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelModule
export ResizeImageJPanelModule

type
    ResizeImageJPanel_Anon_updateFor16Below_1* = ref object of JThread
        jouter*: ResizeImageJPanel

proc newResizeImageJPanel_Anon_updateFor16Below_1*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_updateFor16Below_1
proc initResizeImageJPanel_Anon_updateFor16Below_1*(this: ResizeImageJPanel_Anon_updateFor16Below_1, jouter: ResizeImageJPanel)
method run*(this: ResizeImageJPanel_Anon_updateFor16Below_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsResizeImageJPanel_Anon_updateFor16Below_1(this: ResizeImageJPanel_Anon_updateFor16Below_1) =
    
    discard

proc initResizeImageJPanel_Anon_updateFor16Below_1*(this: ResizeImageJPanel_Anon_updateFor16Below_1, jouter: ResizeImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsResizeImageJPanel_Anon_updateFor16Below_1()
        this.jouter = jouter

proc newResizeImageJPanel_Anon_updateFor16Below_1*(jouter: ResizeImageJPanel): ResizeImageJPanel_Anon_updateFor16Below_1 =
    result = jnewNamed(ResizeImageJPanel_Anon_updateFor16Below_1(), "org.allbinary.image.gui.ResizeImageJPanel_Anon_updateFor16Below_1")
    initResizeImageJPanel_Anon_updateFor16Below_1(result, jouter)

method run*(this: ResizeImageJPanel_Anon_updateFor16Below_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let imageProcessorInput: ImageProcessorInput = this.jouter.getImageProcessorInput()
            let size: int32 = imageProcessorInput.getBufferedImageArray().length
            let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
            var bufferedImage: BufferedImage = nil
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    bufferedImage = bufferedImageArray[0]
                    this.jouter.jTextField1.setText(jstr(((bufferedImage.getWidth() div 16) +% 1) *% 16))
                    this.jouter.jTextField2.setText(jstr(((bufferedImage.getHeight() div 16) +% 1) *% 16))
            this.jouter.getParent().repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newResizeImageJPanel_Anon_updateFor16Below_1Hook1):
    newResizeImageJPanel_Anon_updateFor16Below_1Hook1 = proc (jouter: ResizeImageJPanel): JThread = newResizeImageJPanel_Anon_updateFor16Below_1(jouter)

