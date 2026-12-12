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
# package org.allbinary.input.automation.robot.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule
import org/allbinary/osgi/OSGIServiceVisitorInterface as OSGIServiceVisitorInterfaceModule
export OSGIServiceVisitorInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InputAutomationRobotOSGIServiceVisitor* = ref object of OSGIServiceVisitorInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newInputAutomationRobotOSGIServiceVisitor*(): InputAutomationRobotOSGIServiceVisitor
proc initInputAutomationRobotOSGIServiceVisitor*(this: InputAutomationRobotOSGIServiceVisitor)
method visit*(this: InputAutomationRobotOSGIServiceVisitor, anyType: JObject): JObject {.discardable.}
method visit*(this: InputAutomationRobotOSGIServiceVisitor, osgiServiceInterface: OSGIServiceInterface): bool {.discardable.}

import bundle/input/automation/robot/InputAutomationRobotServiceInterface as InputAutomationRobotServiceInterfaceModule
export InputAutomationRobotServiceInterfaceModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationRobotOSGIServiceVisitor(this: InputAutomationRobotOSGIServiceVisitor) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initInputAutomationRobotOSGIServiceVisitor*(this: InputAutomationRobotOSGIServiceVisitor) =
        this.initFieldsInputAutomationRobotOSGIServiceVisitor()
        discard

proc newInputAutomationRobotOSGIServiceVisitor*(): InputAutomationRobotOSGIServiceVisitor =
    result = jnewNamed(InputAutomationRobotOSGIServiceVisitor(), "org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor")
    initInputAutomationRobotOSGIServiceVisitor(result)

method visit*(this: InputAutomationRobotOSGIServiceVisitor, anyType: JObject): JObject {.discardable.} =
        return this.visit(OSGIServiceInterface(JObject(anyType)))

method visit*(this: InputAutomationRobotOSGIServiceVisitor, osgiServiceInterface: OSGIServiceInterface): bool {.discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "visit")
            let inputAutomationRobotServiceInterface: InputAutomationRobotServiceInterface = InputAutomationRobotServiceInterface(JObject(osgiServiceInterface))
            let inputRobotInterfaceArray: JArray[InputRobotInterface] = inputAutomationRobotServiceInterface.getInputRobotInterfaceArray()
            block:
                var index: int32 = 0
                while index < inputRobotInterfaceArray.length:
                    defer: index = index +% 1
                    this.logUtil.putF(jstr("Adding: ") & jstr(inputRobotInterfaceArray[index].getName()), this, "visit")
                    InputRobotFactory.getInstance().add(inputRobotInterfaceArray[index])
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "visit", e)
            return false

