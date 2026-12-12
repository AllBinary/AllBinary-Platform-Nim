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
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule

type
    UserConfigurationDomDocumentMapping* = ref object of DomDocumentMappingInterface
        userConfigurationInterface*: UserConfigurationInterface

proc newUserConfigurationDomDocumentMapping*(userConfigurationInterface: UserConfigurationInterface): UserConfigurationDomDocumentMapping
proc initUserConfigurationDomDocumentMapping*(this: UserConfigurationDomDocumentMapping, userConfigurationInterface: UserConfigurationInterface)
method toXmlDoc*(this: UserConfigurationDomDocumentMapping): Document {.discardable.}
method toDomDocumentString*(this: UserConfigurationDomDocumentMapping): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/modules/configuration/UserConfigurationView as UserConfigurationViewModule
export UserConfigurationViewModule


# Java field initializers run after the base initializer
proc initFieldsUserConfigurationDomDocumentMapping(this: UserConfigurationDomDocumentMapping) =
    
    discard

proc initUserConfigurationDomDocumentMapping*(this: UserConfigurationDomDocumentMapping, userConfigurationInterface: UserConfigurationInterface) =
        this.initFieldsUserConfigurationDomDocumentMapping()
        this.userConfigurationInterface = userConfigurationInterface

proc newUserConfigurationDomDocumentMapping*(userConfigurationInterface: UserConfigurationInterface): UserConfigurationDomDocumentMapping =
    result = jnewNamed(UserConfigurationDomDocumentMapping(), "org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping")
    initUserConfigurationDomDocumentMapping(result, userConfigurationInterface)

method toXmlDoc*(this: UserConfigurationDomDocumentMapping): Document {.discardable.} =
        var document: Document = DomDocumentHelper.create()
        var node: Node = newUserConfigurationView(this.userConfigurationInterface).toXmlNode(document)
        document.appendChild(node)
        return document

method toDomDocumentString*(this: UserConfigurationDomDocumentMapping): string {.base, discardable.} =
        return XmlDocumentHelper.toString(this.toXmlDoc())

