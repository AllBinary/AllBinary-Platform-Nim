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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import java/awt/EventQueue as EventQueueModule
export EventQueueModule
import org/allbinary/image/ImageTool_Anon_main_1 as ImageTool_Anon_main_1Module
export ImageTool_Anon_main_1Module

type
    ImageTool* = ref object of JObject
        logUtil*: LogUtil

proc newImageTool*(): ImageTool
proc initImageTool*(this: ImageTool)
proc main*(t: typedesc[ImageTool], args: JArray[string])

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/image/gui/ImageToolJFrame as ImageToolJFrameModule
export ImageToolJFrameModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsImageTool(this: ImageTool) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initImageTool*(this: ImageTool) =
        this.initFieldsImageTool()
        discard

proc newImageTool*(): ImageTool =
    result = jnewNamed(ImageTool(), "org.allbinary.image.ImageTool")
    initImageTool(result)

proc main*(t: typedesc[ImageTool], args: JArray[string]) =
        EventQueue.invokeLater(newImageTool_Anon_main_1())

when defined(jStaticCheck):
    proc jStaticCheckImageTool() {.used.} =
        ImageTool.main(default(JArray[string]))


