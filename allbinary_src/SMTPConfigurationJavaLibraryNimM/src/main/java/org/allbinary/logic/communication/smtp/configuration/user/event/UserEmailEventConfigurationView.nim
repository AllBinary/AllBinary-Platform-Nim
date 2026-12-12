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
# package org.allbinary.logic.communication.smtp.configuration.user.event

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
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventConfigurationView* = ref object of DomNodeInterface
        userEmailEventConfigurationInterface*: UserEmailEventConfigurationInterface

proc newUserEmailEventConfigurationView*(node: Node): UserEmailEventConfigurationView
proc newUserEmailEventConfigurationView*(userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface): UserEmailEventConfigurationView
proc initUserEmailEventConfigurationView*(this: UserEmailEventConfigurationView, node: Node)
proc initUserEmailEventConfigurationView*(this: UserEmailEventConfigurationView, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface)
method toXmlNode*(this: UserEmailEventConfigurationView, document: Document): Node {.discardable.}
method getUserEmailEventConfigurationInterface*(this: UserEmailEventConfigurationView): UserEmailEventConfigurationInterface {.base, discardable.}
method setUserEmailEventConfigurationInterface*(this: UserEmailEventConfigurationView, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) {.base.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationData as UserEmailEventConfigurationDataModule
export UserEmailEventConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfiguration as UserEmailEventConfigurationModule
export UserEmailEventConfigurationModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationMapping as UserEmailEventConfigurationMappingModule
export UserEmailEventConfigurationMappingModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventConfigurationView(this: UserEmailEventConfigurationView) =
    
    discard

proc initUserEmailEventConfigurationView*(this: UserEmailEventConfigurationView, node: Node) =
        this.initFieldsUserEmailEventConfigurationView()
        var childNodeList: NodeList = node.getChildNodes()
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var name: string = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.NAME, childNodeList)
        hashMap.put(UserEmailEventConfigurationData.NAME, name)
        var eventListenerClassPath: string = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.LISTENER_CLASSPATH, childNodeList)
        hashMap.put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, eventListenerClassPath)
        this.setUserEmailEventConfigurationInterface(UserEmailEventConfigurationInterface(JObject(newUserEmailEventConfiguration(hashMap))))

proc newUserEmailEventConfigurationView*(node: Node): UserEmailEventConfigurationView =
    result = jnewNamed(UserEmailEventConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView")
    initUserEmailEventConfigurationView(result, node)

proc initUserEmailEventConfigurationView*(this: UserEmailEventConfigurationView, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) =
        this.initFieldsUserEmailEventConfigurationView()
        this.setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface)

proc newUserEmailEventConfigurationView*(userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface): UserEmailEventConfigurationView =
    result = jnewNamed(UserEmailEventConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView")
    initUserEmailEventConfigurationView(result, userEmailEventConfigurationInterface)

method toXmlNode*(this: UserEmailEventConfigurationView, document: Document): Node {.discardable.} =
        var userEmailEventConfigurationMapping: UserEmailEventConfigurationMapping = newUserEmailEventConfigurationMapping(this.getUserEmailEventConfigurationInterface())
        var hashMap: HashMap = userEmailEventConfigurationMapping.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, UserEmailEventConfigurationData.NAME, hashMap)
        return node

method getUserEmailEventConfigurationInterface*(this: UserEmailEventConfigurationView): UserEmailEventConfigurationInterface {.base, discardable.} =
        return this.userEmailEventConfigurationInterface

method setUserEmailEventConfigurationInterface*(this: UserEmailEventConfigurationView, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) {.base.} =
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface

