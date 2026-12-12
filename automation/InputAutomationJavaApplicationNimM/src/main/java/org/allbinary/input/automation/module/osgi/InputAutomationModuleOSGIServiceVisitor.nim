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
# package org.allbinary.input.automation.module.osgi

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
    InputAutomationModuleOSGIServiceVisitor* = ref object of OSGIServiceVisitorInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newInputAutomationModuleOSGIServiceVisitor*(): InputAutomationModuleOSGIServiceVisitor
proc initInputAutomationModuleOSGIServiceVisitor*(this: InputAutomationModuleOSGIServiceVisitor)
method visit*(this: InputAutomationModuleOSGIServiceVisitor, anyType: JObject): JObject {.discardable.}
method visit*(this: InputAutomationModuleOSGIServiceVisitor, osgiServiceInterface: OSGIServiceInterface): bool {.discardable.}

import bundle/input/automation/module/InputAutomationModuleService as InputAutomationModuleServiceModule
export InputAutomationModuleServiceModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule
import org/allbinary/input/automation/configuration/InputAutomationConfigurationUtil as InputAutomationConfigurationUtilModule
export InputAutomationConfigurationUtilModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleOSGIServiceVisitor(this: InputAutomationModuleOSGIServiceVisitor) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initInputAutomationModuleOSGIServiceVisitor*(this: InputAutomationModuleOSGIServiceVisitor) =
        this.initFieldsInputAutomationModuleOSGIServiceVisitor()
        discard

proc newInputAutomationModuleOSGIServiceVisitor*(): InputAutomationModuleOSGIServiceVisitor =
    result = jnewNamed(InputAutomationModuleOSGIServiceVisitor(), "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor")
    initInputAutomationModuleOSGIServiceVisitor(result)

method visit*(this: InputAutomationModuleOSGIServiceVisitor, anyType: JObject): JObject {.discardable.} =
        return this.visit(OSGIServiceInterface(JObject(anyType)))

method visit*(this: InputAutomationModuleOSGIServiceVisitor, osgiServiceInterface: OSGIServiceInterface): bool {.discardable.} =
        try:
            let inputAutomationModuleService: InputAutomationModuleService = InputAutomationModuleService(JObject(osgiServiceInterface))
            let inputAutomationModuleInterfaceArray: JArray[InputAutomationModuleFactoryInterface] = inputAutomationModuleService.getInputAutomationModuleInterfaceArray()
            block:
                var index: int32 = 0
                while index < inputAutomationModuleInterfaceArray.length:
                    defer: index = index +% 1
                    InputAutomationJFrame.getInstance().onAdd(InputAutomationConfigurationUtil.getChangeEvent(inputAutomationModuleInterfaceArray[index]))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "visit", e)
            return false

