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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule

type
    ImageTool_Anon_main_1* = ref object of ARunnable

proc newImageTool_Anon_main_1*(): ImageTool_Anon_main_1
proc initImageTool_Anon_main_1*(this: ImageTool_Anon_main_1)
method run*(this: ImageTool_Anon_main_1)

import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameModule
export ImageToolJFrameModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


proc initImageTool_Anon_main_1*(this: ImageTool_Anon_main_1) =
        initARunnable(this)

proc newImageTool_Anon_main_1*(): ImageTool_Anon_main_1 =
    result = jnewNamed(ImageTool_Anon_main_1(), "org.allbinary.image.ImageTool_Anon_main_1")
    initImageTool_Anon_main_1(result)

method run*(this: ImageTool_Anon_main_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            logUtil.putF(commonStrings.START, this, commonStrings.RUN)
            newImageToolJFrame().setVisible(true)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newImageTool_Anon_main_1Hook0):
    newImageTool_Anon_main_1Hook0 = proc (): ARunnable = newImageTool_Anon_main_1()

