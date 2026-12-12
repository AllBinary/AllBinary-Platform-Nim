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
import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelModule
export CanvasImageJPanelModule

type
    CanvasImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: CanvasImageJPanel

proc newCanvasImageJPanel_Anon_process_1*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_process_1
proc initCanvasImageJPanel_Anon_process_1*(this: CanvasImageJPanel_Anon_process_1, jouter: CanvasImageJPanel)
method run*(this: CanvasImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/CanvasExpandUtil as CanvasExpandUtilModule
export CanvasExpandUtilModule
import org/allbinary/media/image/CanvasTrimUtil as CanvasTrimUtilModule
export CanvasTrimUtilModule
import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsCanvasImageJPanel_Anon_process_1(this: CanvasImageJPanel_Anon_process_1) =
    
    discard

proc initCanvasImageJPanel_Anon_process_1*(this: CanvasImageJPanel_Anon_process_1, jouter: CanvasImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsCanvasImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newCanvasImageJPanel_Anon_process_1*(jouter: CanvasImageJPanel): CanvasImageJPanel_Anon_process_1 =
    result = jnewNamed(CanvasImageJPanel_Anon_process_1(), "org.allbinary.image.gui.CanvasImageJPanel_Anon_process_1")
    initCanvasImageJPanel_Anon_process_1(result, jouter)

method run*(this: CanvasImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let canvasTrimUtil: CanvasTrimUtil = CanvasTrimUtil.getInstance()
            let canvasExpandUtil: CanvasExpandUtil = CanvasExpandUtil.getInstance()
            let leftReduction: int32 = jValueOfInt(this.jouter.widthReductionTextField1.getText())
            let topReduction: int32 = jValueOfInt(this.jouter.heightReductionTextField1.getText())
            let widthReduction: int32 = jValueOfInt(this.jouter.widthReductionTextField.getText())
            let heightReduction: int32 = jValueOfInt(this.jouter.heightReductionTextField.getText())
            if leftReduction <= 0 or topReduction <= 0 or widthReduction <= 0 or heightReduction <= 0:
                canvasTrimUtil.process(this.jouter.getImageProcessorInput(), -leftReduction, -topReduction, -widthReduction, -heightReduction, this.jouter)
                discard
            else:
                canvasExpandUtil.process(this.jouter.getImageProcessorInput(), leftReduction, topReduction, this.jouter)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newCanvasImageJPanel_Anon_process_1Hook1):
    newCanvasImageJPanel_Anon_process_1Hook1 = proc (jouter: CanvasImageJPanel): JThread = newCanvasImageJPanel_Anon_process_1(jouter)

