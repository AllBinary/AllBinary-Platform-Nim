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
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import bundle/input/automation/InputAutomationBundleActivatorListenerInterface as InputAutomationBundleActivatorListenerInterfaceModule
export InputAutomationBundleActivatorListenerInterfaceModule

type
    InputAutomationJFrame_Anon_create_1* = ref object of ARunnable
        inputAutomationBundleActivatorListenerInterface*: InputAutomationBundleActivatorListenerInterface

proc newInputAutomationJFrame_Anon_create_1*(inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface): InputAutomationJFrame_Anon_create_1
proc initInputAutomationJFrame_Anon_create_1*(this: InputAutomationJFrame_Anon_create_1, inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface)
method run*(this: InputAutomationJFrame_Anon_create_1)

import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameOuterModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame_Anon_create_1(this: InputAutomationJFrame_Anon_create_1) =
    
    discard

proc initInputAutomationJFrame_Anon_create_1*(this: InputAutomationJFrame_Anon_create_1, inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface) =
        initARunnable(this)
        this.initFieldsInputAutomationJFrame_Anon_create_1()
        this.inputAutomationBundleActivatorListenerInterface = inputAutomationBundleActivatorListenerInterface

proc newInputAutomationJFrame_Anon_create_1*(inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface): InputAutomationJFrame_Anon_create_1 =
    result = jnewNamed(InputAutomationJFrame_Anon_create_1(), "org.allbinary.input.automation.InputAutomationJFrame_Anon_create_1")
    initInputAutomationJFrame_Anon_create_1(result, inputAutomationBundleActivatorListenerInterface)

method run*(this: InputAutomationJFrame_Anon_create_1) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            logUtil.putF("Running", this, commonStrings.RUN)
            InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic = newInputAutomationJFrame()
            InputRobotFactory.getInstance().addListener(InputAutomationJFrame.getInstance())
            if (not jIsNil(this.inputAutomationBundleActivatorListenerInterface)):
                this.inputAutomationBundleActivatorListenerInterface.registerAsService()
                this.inputAutomationBundleActivatorListenerInterface.useServices()
            InputAutomationJFrame.INPUTAUTOMATION_JFRAMEStatic.setVisible(true)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)

when declared(newInputAutomationJFrame_Anon_create_1Hook1):
    newInputAutomationJFrame_Anon_create_1Hook1 = proc (inputAutomationBundleActivatorListenerInterface: InputAutomationBundleActivatorListenerInterface): ARunnable = newInputAutomationJFrame_Anon_create_1(inputAutomationBundleActivatorListenerInterface)

