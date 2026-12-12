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
import java/util/Set as SetModule
export SetModule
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
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule

type
    UserEmailEventsConfigurationView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        userEmailEventsConfigurationInterface*: UserEmailEventsConfigurationInterface

proc newUserEmailEventsConfigurationView*(node: Node): UserEmailEventsConfigurationView
proc newUserEmailEventsConfigurationView*(userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface): UserEmailEventsConfigurationView
proc initUserEmailEventsConfigurationView*(this: UserEmailEventsConfigurationView, node: Node)
proc initUserEmailEventsConfigurationView*(this: UserEmailEventsConfigurationView, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface)
method getUserEmailEventsConfigurationInterface*(this: UserEmailEventsConfigurationView): UserEmailEventsConfigurationInterface {.base, discardable.}
method toXmlNode*(this: UserEmailEventsConfigurationView, document: Document): Node {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfiguration as UserEmailEventsConfigurationModule
export UserEmailEventsConfigurationModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationData as UserEmailEventConfigurationDataModule
export UserEmailEventConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationView as UserEmailEventConfigurationViewModule
export UserEmailEventConfigurationViewModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationMapping as UserEmailEventsConfigurationMappingModule
export UserEmailEventsConfigurationMappingModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationData as UserEmailEventsConfigurationDataModule
export UserEmailEventsConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventsConfigurationView(this: UserEmailEventsConfigurationView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initUserEmailEventsConfigurationView*(this: UserEmailEventsConfigurationView, node: Node) =
        this.initFieldsUserEmailEventsConfigurationView()
        this.userEmailEventsConfigurationInterface = UserEmailEventsConfigurationInterface(JObject(newUserEmailEventsConfiguration()))
        var childNodeList: NodeList = node.getChildNodes()
        var emailEventConfigurationNodeVector: BasicArrayList = DomSearchHelper.getAllNodesNoThrow(UserEmailEventConfigurationData.NAME, childNodeList)
        let size: int32 = emailEventConfigurationNodeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var userEmailConfigurationNode: Node = Node(JObject(emailEventConfigurationNodeVector.get(index)))
                var userEmailEventConfigurationView: UserEmailEventConfigurationView = newUserEmailEventConfigurationView(userEmailConfigurationNode)
                this.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration(userEmailEventConfigurationView.getUserEmailEventConfigurationInterface())

proc newUserEmailEventsConfigurationView*(node: Node): UserEmailEventsConfigurationView =
    result = jnewNamed(UserEmailEventsConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView")
    initUserEmailEventsConfigurationView(result, node)

proc initUserEmailEventsConfigurationView*(this: UserEmailEventsConfigurationView, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface) =
        this.initFieldsUserEmailEventsConfigurationView()
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface

proc newUserEmailEventsConfigurationView*(userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface): UserEmailEventsConfigurationView =
    result = jnewNamed(UserEmailEventsConfigurationView(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView")
    initUserEmailEventsConfigurationView(result, userEmailEventsConfigurationInterface)

method getUserEmailEventsConfigurationInterface*(this: UserEmailEventsConfigurationView): UserEmailEventsConfigurationInterface {.base, discardable.} =
        return this.userEmailEventsConfigurationInterface

method toXmlNode*(this: UserEmailEventsConfigurationView, document: Document): Node {.discardable.} =
        var userEmailConfigurationMapping: UserEmailEventsConfigurationMapping = newUserEmailEventsConfigurationMapping(this.userEmailEventsConfigurationInterface)
        var node: Node = document.createElement(UserEmailEventsConfigurationData.NAME)
        var emailEventHashMap: HashMap = this.getUserEmailEventsConfigurationInterface().getEventConfigurationHashMap()
        var set: Set = emailEventHashMap.keySet()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF(jstr("Number Of Email Events Specified in file: ") & jstr(set.size()), this, this.commonStrings.CONSTRUCTOR)
        let eventNameArray: JArray[JObject] = set.toArray()
        let size: int32 = eventNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var eventName: string = jCastString(eventNameArray[index])
                var userEmailEventsConfigurationInterface: UserEmailEventConfigurationInterface = UserEmailEventConfigurationInterface(JObject(emailEventHashMap.get(eventName)))
                var userEmailEventConfigurationView: UserEmailEventConfigurationView = newUserEmailEventConfigurationView(userEmailEventsConfigurationInterface)
                node.appendChild(userEmailEventConfigurationView.toXmlNode(document))
        return node

