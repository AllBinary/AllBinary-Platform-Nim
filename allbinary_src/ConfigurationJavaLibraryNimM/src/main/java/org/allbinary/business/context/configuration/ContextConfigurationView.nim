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
# package org.allbinary.business.context.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule

type
    ContextConfigurationView* = ref object of DomNodeInterface
        contextConfigurationInterface*: ContextConfigurationInterface

proc newContextConfigurationView*(node: Node): ContextConfigurationView
proc newContextConfigurationView*(contextConfigurationInterface: ContextConfigurationInterface): ContextConfigurationView
proc initContextConfigurationView*(this: ContextConfigurationView, node: Node)
proc initContextConfigurationView*(this: ContextConfigurationView, contextConfigurationInterface: ContextConfigurationInterface)
method getContextConfigurationInterface*(this: ContextConfigurationView): ContextConfigurationInterface {.base, discardable.}
method toXmlNode*(this: ContextConfigurationView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData as EmailServerConfigurationDataModule
export EmailServerConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationView as EmailServerConfigurationViewModule
export EmailServerConfigurationViewModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/business/context/configuration/ContextConfiguration as ContextConfigurationModule
export ContextConfigurationModule
import org/allbinary/business/context/configuration/ContextConfigurationData as ContextConfigurationDataModule
export ContextConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsContextConfigurationView(this: ContextConfigurationView) =
    
    discard

proc initContextConfigurationView*(this: ContextConfigurationView, node: Node) =
        this.initFieldsContextConfigurationView()
        var childNodeList: NodeList = node.getChildNodes()
        this.contextConfigurationInterface = newContextConfiguration()
        var emailConfigurationNode: Node = DomSearchHelper.getNode(EmailServerConfigurationData.NAME, childNodeList)
        var emailServerConfigurationView: EmailServerConfigurationView = newEmailServerConfigurationView(emailConfigurationNode)
        this.contextConfigurationInterface.setEmailServerConfigurationInterface(EmailServerConfigurationInterface(JObject(emailServerConfigurationView.getEmailConfigurationInterface())))

proc newContextConfigurationView*(node: Node): ContextConfigurationView =
    result = jnewNamed(ContextConfigurationView(), "org.allbinary.business.context.configuration.ContextConfigurationView")
    initContextConfigurationView(result, node)

proc initContextConfigurationView*(this: ContextConfigurationView, contextConfigurationInterface: ContextConfigurationInterface) =
        this.initFieldsContextConfigurationView()
        this.contextConfigurationInterface = contextConfigurationInterface

proc newContextConfigurationView*(contextConfigurationInterface: ContextConfigurationInterface): ContextConfigurationView =
    result = jnewNamed(ContextConfigurationView(), "org.allbinary.business.context.configuration.ContextConfigurationView")
    initContextConfigurationView(result, contextConfigurationInterface)

method getContextConfigurationInterface*(this: ContextConfigurationView): ContextConfigurationInterface {.base, discardable.} =
        return this.contextConfigurationInterface

method toXmlNode*(this: ContextConfigurationView, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(ContextConfigurationData.getInstance().NAME)
        var emailServerConfigurationView: EmailServerConfigurationView = newEmailServerConfigurationView(this.getContextConfigurationInterface().getEmailServerConfigurationInterface())
        node.appendChild(emailServerConfigurationView.toXmlNode(document))
        return node

