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
# package org.allbinary.logic.communication.smtp.configuration.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule

type
    UserEmailConfigurationView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        userEmailConfigurationInterface*: UserEmailConfigurationInterface

proc newUserEmailConfigurationView*(node: Node): UserEmailConfigurationView
proc newUserEmailConfigurationView*(userEmailConfigurationInterface: UserEmailConfigurationInterface): UserEmailConfigurationView
proc initUserEmailConfigurationView*(this: UserEmailConfigurationView, node: Node)
proc initUserEmailConfigurationView*(this: UserEmailConfigurationView, userEmailConfigurationInterface: UserEmailConfigurationInterface)
method getEmailConfigurationInterface*(this: UserEmailConfigurationView): UserEmailConfigurationInterface {.base, discardable.}
method toXmlNode*(this: UserEmailConfigurationView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationData as UserEmailEventsConfigurationDataModule
export UserEmailEventsConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationView as UserEmailEventsConfigurationViewModule
export UserEmailEventsConfigurationViewModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfiguration as UserEmailConfigurationModule
export UserEmailConfigurationModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationMapping as UserEmailConfigurationMappingModule
export UserEmailConfigurationMappingModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationData as UserEmailConfigurationDataModule
export UserEmailConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailConfigurationView(this: UserEmailConfigurationView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initUserEmailConfigurationView*(this: UserEmailConfigurationView, node: Node) =
        this.initFieldsUserEmailConfigurationView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        this.userEmailConfigurationInterface = UserEmailConfigurationInterface(JObject(newUserEmailConfiguration()))
        var childNodeList: NodeList = node.getChildNodes()
        var userEmailEventsConfigurationNode: Node = DomSearchHelper.getNodeNoThrow(UserEmailEventsConfigurationData.NAME, childNodeList)
        var userEmailEventsConfigurationView: UserEmailEventsConfigurationView = newUserEmailEventsConfigurationView(userEmailEventsConfigurationNode)
        this.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface())

proc newUserEmailConfigurationView*(node: Node): UserEmailConfigurationView =
    result = jnewNamed(UserEmailConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView")
    initUserEmailConfigurationView(result, node)

proc initUserEmailConfigurationView*(this: UserEmailConfigurationView, userEmailConfigurationInterface: UserEmailConfigurationInterface) =
        this.initFieldsUserEmailConfigurationView()
        this.userEmailConfigurationInterface = userEmailConfigurationInterface

proc newUserEmailConfigurationView*(userEmailConfigurationInterface: UserEmailConfigurationInterface): UserEmailConfigurationView =
    result = jnewNamed(UserEmailConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView")
    initUserEmailConfigurationView(result, userEmailConfigurationInterface)

method getEmailConfigurationInterface*(this: UserEmailConfigurationView): UserEmailConfigurationInterface {.base, discardable.} =
        return this.userEmailConfigurationInterface

method toXmlNode*(this: UserEmailConfigurationView, document: Document): Node {.discardable.} =
        var emailConfigurationMapping: UserEmailConfigurationMapping = newUserEmailConfigurationMapping(this.userEmailConfigurationInterface)
        var hashMap: HashMap = emailConfigurationMapping.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, UserEmailConfigurationData.NAME, hashMap)
        var userEmailConfigurationInterface: UserEmailConfigurationInterface = this.getEmailConfigurationInterface()
        var userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface()
        var userEmailEventsConfigurationView: UserEmailEventsConfigurationView = newUserEmailEventsConfigurationView(userEmailEventsConfigurationInterface)
        node.appendChild(userEmailEventsConfigurationView.toXmlNode(document))
        return node

