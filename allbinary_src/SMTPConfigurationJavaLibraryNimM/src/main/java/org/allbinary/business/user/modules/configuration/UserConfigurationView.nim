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
# package org.allbinary.business.user.modules.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule

type
    UserConfigurationView* = ref object of DomNodeInterface
        userConfigurationInterface*: UserConfigurationInterface

proc newUserConfigurationView*(node: Node): UserConfigurationView
proc newUserConfigurationView*(userConfigurationInterface: UserConfigurationInterface): UserConfigurationView
proc initUserConfigurationView*(this: UserConfigurationView, node: Node)
proc initUserConfigurationView*(this: UserConfigurationView, userConfigurationInterface: UserConfigurationInterface)
method getUserConfigurationInterface*(this: UserConfigurationView): UserConfigurationInterface {.base, discardable.}
method toXmlNode*(this: UserConfigurationView, document: Document): Node {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/time/created/TimeCreatedView as TimeCreatedViewModule
export TimeCreatedViewModule
import org/allbinary/business/time/modified/TimeLastModifiedView as TimeLastModifiedViewModule
export TimeLastModifiedViewModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationData as UserEmailConfigurationDataModule
export UserEmailConfigurationDataModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationView as UserEmailConfigurationViewModule
export UserEmailConfigurationViewModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/business/user/modules/configuration/UserConfiguration as UserConfigurationModule
export UserConfigurationModule
import org/allbinary/business/user/modules/configuration/UserConfigurationData as UserConfigurationDataModule
export UserConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserConfigurationView(this: UserConfigurationView) =
    
    discard

proc initUserConfigurationView*(this: UserConfigurationView, node: Node) =
        this.initFieldsUserConfigurationView()
        this.userConfigurationInterface = UserConfigurationInterface(JObject(newUserConfiguration()))
        var childNodeList: NodeList = node.getChildNodes()
        var emailConfigurationNode: Node = DomSearchHelper.getNode(UserEmailConfigurationData.NAME, childNodeList)
        var userEmailConfigurationView: UserEmailConfigurationView = newUserEmailConfigurationView(emailConfigurationNode)
        var userEmailConfigurationInterface: UserEmailConfigurationInterface = UserEmailConfigurationInterface(JObject(userEmailConfigurationView.getEmailConfigurationInterface()))
        this.userConfigurationInterface.setUserEmailConfigurationInterface(userEmailConfigurationInterface)
        var timeCreatedNode: Node = DomSearchHelper.getNode(EntryData.getInstance().TIMECREATED, childNodeList)
        var timeCreatedView: TimeCreatedView = newTimeCreatedView(timeCreatedNode)
        this.userConfigurationInterface.setTimeCreated(timeCreatedView.getTimeCreated())
        var timeLastModifiedNode: Node = DomSearchHelper.getNode(EntryData.getInstance().LASTMODIFIED, childNodeList)
        var timeLastModifiedView: TimeLastModifiedView = newTimeLastModifiedView(timeLastModifiedNode)
        this.userConfigurationInterface.setTimeLastModified(timeLastModifiedView.getTimeLastModified())

proc newUserConfigurationView*(node: Node): UserConfigurationView =
    result = jnewNamed(UserConfigurationView(), "org.allbinary.business.user.modules.configuration.UserConfigurationView")
    initUserConfigurationView(result, node)

proc initUserConfigurationView*(this: UserConfigurationView, userConfigurationInterface: UserConfigurationInterface) =
        this.initFieldsUserConfigurationView()
        this.userConfigurationInterface = userConfigurationInterface

proc newUserConfigurationView*(userConfigurationInterface: UserConfigurationInterface): UserConfigurationView =
    result = jnewNamed(UserConfigurationView(), "org.allbinary.business.user.modules.configuration.UserConfigurationView")
    initUserConfigurationView(result, userConfigurationInterface)

method getUserConfigurationInterface*(this: UserConfigurationView): UserConfigurationInterface {.base, discardable.} =
        return this.userConfigurationInterface

method toXmlNode*(this: UserConfigurationView, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(UserConfigurationData.NAME)
        var userEmailConfigurationView: UserEmailConfigurationView = newUserEmailConfigurationView(this.userConfigurationInterface.getUserEmailConfigurationInterface())
        node.appendChild(userEmailConfigurationView.toXmlNode(document))
        var timeCreatedView: TimeCreatedView = newTimeCreatedView(this.userConfigurationInterface.getTimeCreated())
        node.appendChild(timeCreatedView.toXmlNode(document))
        var timeLastModifiedView: TimeLastModifiedView = newTimeLastModifiedView(this.userConfigurationInterface.getTimeLastModified())
        node.appendChild(timeLastModifiedView.toXmlNode(document))
        return node

