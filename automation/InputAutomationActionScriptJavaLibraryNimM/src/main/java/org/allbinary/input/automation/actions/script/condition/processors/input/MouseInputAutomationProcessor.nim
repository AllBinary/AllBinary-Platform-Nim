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
# package org.allbinary.input.automation.actions.script.condition.processors.input

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputInterface as MouseActionScriptInputInterfaceModule
export MouseActionScriptInputInterfaceModule

type
    MouseInputAutomationProcessor* = ref object of JObject

proc newMouseInputAutomationProcessor*(): MouseInputAutomationProcessor
proc initMouseInputAutomationProcessor*(this: MouseInputAutomationProcessor)
proc process*(t: typedesc[MouseInputAutomationProcessor], mouseActionScriptInputInterface: MouseActionScriptInputInterface)

import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


proc initMouseInputAutomationProcessor*(this: MouseInputAutomationProcessor) =
        discard
        discard

proc newMouseInputAutomationProcessor*(): MouseInputAutomationProcessor =
    result = jnewNamed(MouseInputAutomationProcessor(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor")
    initMouseInputAutomationProcessor(result)

proc process*(t: typedesc[MouseInputAutomationProcessor], mouseActionScriptInputInterface: MouseActionScriptInputInterface) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(newStringMaker().append("Start - Processing Mouse Input at: ").append(mouseActionScriptInputInterface.getPoint().toString()).append(" clicks: ").appendint(mouseActionScriptInputInterface.getButtonClicks()).toString(), "MouseInputAutomationProcessor", commonStrings.PROCESS)
        var inputRobotInterface: InputRobotInterface = mouseActionScriptInputInterface.getInputRobotInterface()
        if mouseActionScriptInputInterface.getPoint().x != -1 and mouseActionScriptInputInterface.getPoint().y != -1:
            inputRobotInterface.mouseMove(mouseActionScriptInputInterface.getPoint())
        JThread.sleep(mouseActionScriptInputInterface.getTime())
        if mouseActionScriptInputInterface.getButtonClicks() != 0:
            inputRobotInterface.mousePress(mouseActionScriptInputInterface.getButtonClicks())
            JThread.sleep(mouseActionScriptInputInterface.getTime())
            inputRobotInterface.mouseRelease(mouseActionScriptInputInterface.getButtonClicks())
        JThread.sleep(mouseActionScriptInputInterface.getTime())

when defined(jStaticCheck):
    proc jStaticCheckMouseInputAutomationProcessor() {.used.} =
        MouseInputAutomationProcessor.process(default(MouseActionScriptInputInterface))


