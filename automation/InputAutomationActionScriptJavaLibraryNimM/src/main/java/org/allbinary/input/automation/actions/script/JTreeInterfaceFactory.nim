#[
  
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
]#
# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/actions/script/JTreeInterface as JTreeInterfaceModule
export JTreeInterfaceModule

type
    JTreeInterfaceFactory* = ref object of JObject
        jTreeInterface*: JTreeInterface

proc newJTreeInterfaceFactory*(): JTreeInterfaceFactory
proc getInstance*(t: typedesc[JTreeInterfaceFactory]): JTreeInterfaceFactory {.discardable.}
method set*(this: JTreeInterfaceFactory, jTreeInterface: JTreeInterface) {.base.}
method getJTreeInterface*(this: JTreeInterfaceFactory): JTreeInterface {.base, discardable.}


var JTreeInterfaceFactory_instanceValue: JTreeInterfaceFactory
var JTreeInterfaceFactory_instanceSet = false
proc instance*(t: typedesc[JTreeInterfaceFactory]): JTreeInterfaceFactory =
    if not JTreeInterfaceFactory_instanceSet:
        JTreeInterfaceFactory_instanceSet = true
        JTreeInterfaceFactory_instanceValue = newJTreeInterfaceFactory()
    JTreeInterfaceFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsJTreeInterfaceFactory(this: JTreeInterfaceFactory) =
    
    discard

proc initJTreeInterfaceFactory*(this: JTreeInterfaceFactory) =
    this.initFieldsJTreeInterfaceFactory()

proc newJTreeInterfaceFactory*(): JTreeInterfaceFactory =
    result = JTreeInterfaceFactory()
    initJTreeInterfaceFactory(result)

proc getInstance*(t: typedesc[JTreeInterfaceFactory]): JTreeInterfaceFactory {.discardable.} =
        return JTreeInterfaceFactory.instance

method set*(this: JTreeInterfaceFactory, jTreeInterface: JTreeInterface) {.base.} =
        this.jTreeInterface = jTreeInterface

method getJTreeInterface*(this: JTreeInterfaceFactory): JTreeInterface {.base, discardable.} =
        return this.jTreeInterface

when defined(jStaticCheck):
    proc jStaticCheckJTreeInterfaceFactory() {.used.} =
        discard JTreeInterfaceFactory.getInstance()
        discard JTreeInterfaceFactory.instance


