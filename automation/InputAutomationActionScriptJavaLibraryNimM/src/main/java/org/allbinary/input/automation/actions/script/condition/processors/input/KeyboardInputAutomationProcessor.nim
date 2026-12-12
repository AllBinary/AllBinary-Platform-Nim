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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Thread as ThreadModule
export ThreadModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputInterface as KeyboardActionScriptInputInterfaceModule
export KeyboardActionScriptInputInterfaceModule

type
    KeyboardInputAutomationProcessor* = ref object of JObject

proc newKeyboardInputAutomationProcessor*(): KeyboardInputAutomationProcessor
proc initKeyboardInputAutomationProcessor*(this: KeyboardInputAutomationProcessor)
proc process*(t: typedesc[KeyboardInputAutomationProcessor], keyActionScriptInputInterface: KeyboardActionScriptInputInterface)

import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule


proc initKeyboardInputAutomationProcessor*(this: KeyboardInputAutomationProcessor) =
        discard
        discard

proc newKeyboardInputAutomationProcessor*(): KeyboardInputAutomationProcessor =
    result = jnewNamed(KeyboardInputAutomationProcessor(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor")
    initKeyboardInputAutomationProcessor(result)

proc process*(t: typedesc[KeyboardInputAutomationProcessor], keyActionScriptInputInterface: KeyboardActionScriptInputInterface) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(keyActionScriptInputInterface.toString()), "KeyInputAutomationProcessor", commonStrings.PROCESS)
        var inputRobotInterface: InputRobotInterface = keyActionScriptInputInterface.getInputRobotInterface()
        var integer: JArray[int32] = keyActionScriptInputInterface.getKeyArray()
        if keyActionScriptInputInterface.getDelayBetweenKeys() == 0:
            block:
                var index: int32 = 0
                while index < keyActionScriptInputInterface.getKeyArray().length:
                    defer: index = index +% 1
                    if keyActionScriptInputInterface.isPress():
                        inputRobotInterface.keyPress(integer[index])
            JThread.sleep(keyActionScriptInputInterface.getTime())
            block:
                var index: int32 = keyActionScriptInputInterface.getKeyArray().length -% 1
                while index >= 0:
                    defer: index = index -% 1
                    if keyActionScriptInputInterface.isRelease():
                        inputRobotInterface.keyRelease(integer[index])
        else:
            block:
                var index: int32 = 0
                while index < keyActionScriptInputInterface.getKeyArray().length:
                    defer: index = index +% 1
                    if keyActionScriptInputInterface.isPress():
                        inputRobotInterface.keyPress(integer[index])
                    JThread.sleep(keyActionScriptInputInterface.getTime())
                    if keyActionScriptInputInterface.isRelease():
                        inputRobotInterface.keyRelease(integer[index])
                    var timeHelper: TimeDelayHelper = newTimeDelayHelper(keyActionScriptInputInterface.getDelayBetweenKeys())
                    var toLong: int32 = 0
                    while (not timeHelper.isTimeTNT()) or toLong > 6000:
                        toLong = toLong +% 1
                        JThread.sleep(50)

when defined(jStaticCheck):
    proc jStaticCheckKeyboardInputAutomationProcessor() {.used.} =
        KeyboardInputAutomationProcessor.process(default(KeyboardActionScriptInputInterface))


