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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/AbstractInputAutomationFactory as AbstractInputAutomationFactoryModule
export AbstractInputAutomationFactoryModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule

type
    GenericModuleFactory* = ref object of AbstractInputAutomationFactory

proc newGenericModuleFactory*(): GenericModuleFactory
proc initGenericModuleFactory*(this: GenericModuleFactory)
method getInstance*(this: GenericModuleFactory): RunnableInterface {.discardable.}

import org/allbinary/input/automation/module/InputAutomationActionInterface as InputAutomationActionInterfaceModule
export InputAutomationActionInterfaceModule
import org/allbinary/input/automation/module/InputAutomationModuleData as InputAutomationModuleDataModule
export InputAutomationModuleDataModule
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel as GenericModuleConfigurationJPanelModule
export GenericModuleConfigurationJPanelModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule
import org/allbinary/input/automation/module/generic/constraints/NoImageComparatorConstraints as NoImageComparatorConstraintsModule
export NoImageComparatorConstraintsModule
import org/allbinary/input/automation/module/generic/constraints/NoMotionRectangleConstraints as NoMotionRectangleConstraintsModule
export NoMotionRectangleConstraintsModule
import org/allbinary/input/automation/module/generic/GenericInputAutomationAction as GenericInputAutomationActionModule
export GenericInputAutomationActionModule
import org/allbinary/input/automation/module/generic/GenericInputAutomationWorker as GenericInputAutomationWorkerModule
export GenericInputAutomationWorkerModule

var GenericModuleFactory_NAMEValue: string
var GenericModuleFactory_NAMESet = false
var GenericModuleFactory_NAMEFailed = false
proc NAME*(t: typedesc[GenericModuleFactory]): string =
    if not GenericModuleFactory_NAMESet:
        GenericModuleFactory_NAMESet = true
        try:
            GenericModuleFactory_NAMEValue = jstr("Generic") & jstr(InputAutomationModuleData.MODULE_NAME_END)
        except JException:
            GenericModuleFactory_NAMEFailed = true
            raise
    elif GenericModuleFactory_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericModuleFactory")
    GenericModuleFactory_NAMEValue
proc `NAME=`*(t: typedesc[GenericModuleFactory], value: string) =
    GenericModuleFactory_NAMESet = true
    GenericModuleFactory_NAMEValue = value


proc initGenericModuleFactory*(this: GenericModuleFactory) =
        initAbstractInputAutomationFactory(this, GenericModuleFactory.NAME, newGenericModuleConfigurationJPanel())

proc newGenericModuleFactory*(): GenericModuleFactory =
    result = jnewNamed(GenericModuleFactory(), "org.allbinary.input.automation.module.generic.GenericModuleFactory")
    initGenericModuleFactory(result)

method getInstance*(this: GenericModuleFactory): RunnableInterface {.discardable.} =
        var genericProfile: GenericProfile = (GenericModuleConfigurationJPanel(JObject(this.getConfigurationJPanel()))).getSelectedGenericProfile()
        var inputAutomationActionInterface: InputAutomationActionInterface = InputAutomationActionInterface(JObject(newGenericInputAutomationAction()))
        return RunnableInterface(JObject(newGenericInputAutomationWorker(inputAutomationActionInterface, genericProfile, newNoMotionRectangleConstraints(), newNoImageComparatorConstraints())))

when defined(jStaticCheck):
    proc jStaticCheckGenericModuleFactory() {.used.} =
        discard GenericModuleFactory.NAME


when defined(jClinits):
    proc jclinitGenericModuleFactory*() =
        discard GenericModuleFactory.NAME


when declared(newGenericModuleFactoryHook0):
    newGenericModuleFactoryHook0 = proc (): AbstractInputAutomationFactory = newGenericModuleFactory()

