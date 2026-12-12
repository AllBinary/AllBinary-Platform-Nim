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
import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelModule
export RotationImageJPanelModule

type
    RotationImageJPanel_Anon_process_1* = ref object of JThread
        jouter*: RotationImageJPanel

proc newRotationImageJPanel_Anon_process_1*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_process_1
proc initRotationImageJPanel_Anon_process_1*(this: RotationImageJPanel_Anon_process_1, jouter: RotationImageJPanel)
method run*(this: RotationImageJPanel_Anon_process_1)

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageArrayRotationUtil as ImageArrayRotationUtilModule
export ImageArrayRotationUtilModule
import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotationImageJPanel_Anon_process_1(this: RotationImageJPanel_Anon_process_1) =
    
    discard

proc initRotationImageJPanel_Anon_process_1*(this: RotationImageJPanel_Anon_process_1, jouter: RotationImageJPanel) =
        when declared(initJThread): initJThread(this)
        this.initFieldsRotationImageJPanel_Anon_process_1()
        this.jouter = jouter

proc newRotationImageJPanel_Anon_process_1*(jouter: RotationImageJPanel): RotationImageJPanel_Anon_process_1 =
    result = jnewNamed(RotationImageJPanel_Anon_process_1(), "org.allbinary.image.gui.RotationImageJPanel_Anon_process_1")
    initRotationImageJPanel_Anon_process_1(result, jouter)

method run*(this: RotationImageJPanel_Anon_process_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let angleAsString: string = jCastString(this.jouter.totalAngleJComboBox.getSelectedItem())
            ImageArrayRotationUtil.getInstance().process(this.jouter.getImageProcessorInput(), angleAsString, this.jouter)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e)

when declared(newRotationImageJPanel_Anon_process_1Hook1):
    newRotationImageJPanel_Anon_process_1Hook1 = proc (jouter: RotationImageJPanel): JThread = newRotationImageJPanel_Anon_process_1(jouter)

