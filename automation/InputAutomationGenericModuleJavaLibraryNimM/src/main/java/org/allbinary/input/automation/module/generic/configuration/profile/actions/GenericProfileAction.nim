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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScript as GenericProfileActionScriptModule
export GenericProfileActionScriptModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelModule
export GenericProfileActionJPanelModule

type
    GenericProfileAction* = ref object of DomNodeInterface
        logUtil*: LogUtil
        name*: string
        genericProfileActionScript*: GenericProfileActionScript
        genericProfileActionJPanel*: GenericProfileActionJPanel

proc newGenericProfileAction*(genericProfileActionJPanel: GenericProfileActionJPanel, node: Node): GenericProfileAction
proc newGenericProfileAction*(name: string): GenericProfileAction
proc initGenericProfileAction*(this: GenericProfileAction, genericProfileActionJPanel: GenericProfileActionJPanel, node: Node)
proc initGenericProfileAction*(this: GenericProfileAction, name: string)
method getName*(this: GenericProfileAction): string {.base, discardable.}
method setName*(this: GenericProfileAction, name: string) {.base.}
method toHashMap*(this: GenericProfileAction): HashMap {.base, discardable.}
method toXmlNode*(this: GenericProfileAction, document: Document): Node {.discardable.}
method getGenericProfileActionScript*(this: GenericProfileAction): GenericProfileActionScript {.base, discardable.}
method setGenericProfileActionScript*(this: GenericProfileAction, genericProfileActionScript: GenericProfileActionScript) {.base.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData as GenericProfileActionDataModule
export GenericProfileActionDataModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileAction(this: GenericProfileAction) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initGenericProfileAction*(this: GenericProfileAction, genericProfileActionJPanel: GenericProfileActionJPanel, node: Node) =
        this.initFieldsGenericProfileAction()
        var actionNameNode: Node = DomSearchHelper.getNode(GenericProfileActionData.NAME, node.getChildNodes())
        if (not jIsNil(actionNameNode)):
            this.name = DomNodeHelper.getTextNodeValue(actionNameNode)
            discard
        else:
            raise newJException("Exception", "Profile Action Name Node Null")
        this.setGenericProfileActionScript(newGenericProfileActionScript(this.genericProfileActionJPanel, node))

proc newGenericProfileAction*(genericProfileActionJPanel: GenericProfileActionJPanel, node: Node): GenericProfileAction =
    result = jnewNamed(GenericProfileAction(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction")
    initGenericProfileAction(result, genericProfileActionJPanel, node)

proc initGenericProfileAction*(this: GenericProfileAction, name: string) =
        this.initFieldsGenericProfileAction()
        this.name = name
        this.setGenericProfileActionScript(newGenericProfileActionScript(this.genericProfileActionJPanel))

proc newGenericProfileAction*(name: string): GenericProfileAction =
    result = jnewNamed(GenericProfileAction(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction")
    initGenericProfileAction(result, name)

method getName*(this: GenericProfileAction): string {.base, discardable.} =
        return this.name

method setName*(this: GenericProfileAction, name: string) {.base.} =
        this.name = name

method toHashMap*(this: GenericProfileAction): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(GenericProfileActionData.NAME, this.name)
        this.logUtil.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: GenericProfileAction, document: Document): Node {.discardable.} =
        var node: Node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionData.NAME, this.toHashMap())
        node.appendChild(this.getGenericProfileActionScript().toXmlNode(document))
        return node

method getGenericProfileActionScript*(this: GenericProfileAction): GenericProfileActionScript {.base, discardable.} =
        return this.genericProfileActionScript

method setGenericProfileActionScript*(this: GenericProfileAction, genericProfileActionScript: GenericProfileActionScript) {.base.} =
        this.genericProfileActionScript = genericProfileActionScript

