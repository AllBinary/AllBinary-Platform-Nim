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
# package org.allbinary.logic.communication.smtp.configuration.server

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule

type
    EmailServerConfigurationView* = ref object of DomNodeInterface
        emailServerConfigurationInterface*: EmailServerConfigurationInterface

proc newEmailServerConfigurationView*(node: Node): EmailServerConfigurationView
proc newEmailServerConfigurationView*(emailServerConfigurationInterface: EmailServerConfigurationInterface): EmailServerConfigurationView
proc initEmailServerConfigurationView*(this: EmailServerConfigurationView, node: Node)
proc initEmailServerConfigurationView*(this: EmailServerConfigurationView, emailServerConfigurationInterface: EmailServerConfigurationInterface)
method getEmailConfigurationInterface*(this: EmailServerConfigurationView): EmailServerConfigurationInterface {.base, discardable.}
method toXmlNode*(this: EmailServerConfigurationView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData as EmailServerConfigurationDataModule
export EmailServerConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfiguration as EmailServerConfigurationModule
export EmailServerConfigurationModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationMapping as EmailServerConfigurationMappingModule
export EmailServerConfigurationMappingModule


# Java field initializers run after the base initializer
proc initFieldsEmailServerConfigurationView(this: EmailServerConfigurationView) =
    
    discard

proc initEmailServerConfigurationView*(this: EmailServerConfigurationView, node: Node) =
        this.initFieldsEmailServerConfigurationView()
        var childNodeList: NodeList = node.getChildNodes()
        var server: string = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.SERVER, childNodeList)
        var accountName: string = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.ACCOUNT, childNodeList)
        var password: string = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.PASSWORD, childNodeList)
        this.emailServerConfigurationInterface = EmailServerConfigurationInterface(JObject(newEmailServerConfiguration(accountName, password, server)))

proc newEmailServerConfigurationView*(node: Node): EmailServerConfigurationView =
    result = jnewNamed(EmailServerConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView")
    initEmailServerConfigurationView(result, node)

proc initEmailServerConfigurationView*(this: EmailServerConfigurationView, emailServerConfigurationInterface: EmailServerConfigurationInterface) =
        this.initFieldsEmailServerConfigurationView()
        this.emailServerConfigurationInterface = emailServerConfigurationInterface

proc newEmailServerConfigurationView*(emailServerConfigurationInterface: EmailServerConfigurationInterface): EmailServerConfigurationView =
    result = jnewNamed(EmailServerConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView")
    initEmailServerConfigurationView(result, emailServerConfigurationInterface)

method getEmailConfigurationInterface*(this: EmailServerConfigurationView): EmailServerConfigurationInterface {.base, discardable.} =
        return this.emailServerConfigurationInterface

method toXmlNode*(this: EmailServerConfigurationView, document: Document): Node {.discardable.} =
        var emailConfigurationMapping: EmailServerConfigurationMapping = newEmailServerConfigurationMapping(this.emailServerConfigurationInterface)
        var hashMap: HashMap = emailConfigurationMapping.toHashMap()
        var node: Node = ModDomHelper.createNodeWithValueNodes(document, EmailServerConfigurationData.NAME, hashMap)
        return node

