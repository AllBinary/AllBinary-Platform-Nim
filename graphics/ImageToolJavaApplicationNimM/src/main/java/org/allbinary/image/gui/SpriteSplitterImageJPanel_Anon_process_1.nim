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
import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelModule
export SpriteSplitterImageJPanelModule

type
    SpriteSplitterImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: SpriteSplitterImageJPanel

proc newSpriteSplitterImageJPanel_Anon_process_1*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_process_1
proc initSpriteSplitterImageJPanel_Anon_process_1*(this: SpriteSplitterImageJPanel_Anon_process_1, jouter: SpriteSplitterImageJPanel)
method run*(this: SpriteSplitterImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/SpriteSplitterUtil as SpriteSplitterUtilModule
export SpriteSplitterUtilModule
import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsSpriteSplitterImageJPanel_Anon_process_1(this: SpriteSplitterImageJPanel_Anon_process_1) =
    
    discard

proc initSpriteSplitterImageJPanel_Anon_process_1*(this: SpriteSplitterImageJPanel_Anon_process_1, jouter: SpriteSplitterImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsSpriteSplitterImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newSpriteSplitterImageJPanel_Anon_process_1*(jouter: SpriteSplitterImageJPanel): SpriteSplitterImageJPanel_Anon_process_1 =
    result = jnewNamed(SpriteSplitterImageJPanel_Anon_process_1(), "org.allbinary.image.gui.SpriteSplitterImageJPanel_Anon_process_1")
    initSpriteSplitterImageJPanel_Anon_process_1(result, jouter)

method run*(this: SpriteSplitterImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let spriteSplitterUtil: SpriteSplitterUtil = SpriteSplitterUtil.getInstance()
            let spriteType: string = jCastString(this.jouter.spriteTypeJComboBox.getSelectedItem())
            let totalFrames: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.totalFramesJComboBox.getSelectedItem())))
            let totalAnimations: int32 = jUnboxInteger(jValueOfInt(jCastString(this.jouter.totalAnimationsJComboBox.getSelectedItem())))
            let widthReduction: int32 = jValueOfInt(this.jouter.widthReductionTextField.getText())
            let heightReduction: int32 = jValueOfInt(this.jouter.heightReductionTextField.getText())
            let increaseWidth: int32 = jValueOfInt(this.jouter.increaseWidthTextField.getText())
            let increaseHeight: int32 = jValueOfInt(this.jouter.increaseHeightTextField.getText())
            spriteSplitterUtil.process(this.jouter.getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, this.jouter)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newSpriteSplitterImageJPanel_Anon_process_1Hook1):
    newSpriteSplitterImageJPanel_Anon_process_1Hook1 = proc (jouter: SpriteSplitterImageJPanel): JThread = newSpriteSplitterImageJPanel_Anon_process_1(jouter)

