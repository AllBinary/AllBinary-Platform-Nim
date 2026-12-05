# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java

type
    JTreeInterface* = ref object of JObject

proc newJTreeInterface*(): JTreeInterface = JTreeInterface()



method updateJTree*(this: JTreeInterface) {.base.} =
        raise newJException("AbstractMethodError", "updateJTree")

method getActionScriptJTree*(this: JTreeInterface): JTree {.base, discardable.} =
        raise newJException("AbstractMethodError", "getActionScriptJTree")

