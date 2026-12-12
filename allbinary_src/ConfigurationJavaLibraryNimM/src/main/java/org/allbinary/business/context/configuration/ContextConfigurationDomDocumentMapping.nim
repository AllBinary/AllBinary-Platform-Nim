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
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule

type
    ContextConfigurationDomDocumentMapping* = ref object of DomDocumentMappingInterface
        contextConfigurationInterface*: ContextConfigurationInterface

proc newContextConfigurationDomDocumentMapping*(contextConfigurationInterface: ContextConfigurationInterface): ContextConfigurationDomDocumentMapping
proc initContextConfigurationDomDocumentMapping*(this: ContextConfigurationDomDocumentMapping, contextConfigurationInterface: ContextConfigurationInterface)
method toXmlDoc*(this: ContextConfigurationDomDocumentMapping): Document {.discardable.}
method toDomDocumentString*(this: ContextConfigurationDomDocumentMapping): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/configuration/ContextConfigurationView as ContextConfigurationViewModule
export ContextConfigurationViewModule


# Java field initializers run after the base initializer
proc initFieldsContextConfigurationDomDocumentMapping(this: ContextConfigurationDomDocumentMapping) =
    
    discard

proc initContextConfigurationDomDocumentMapping*(this: ContextConfigurationDomDocumentMapping, contextConfigurationInterface: ContextConfigurationInterface) =
        this.initFieldsContextConfigurationDomDocumentMapping()
        this.contextConfigurationInterface = contextConfigurationInterface

proc newContextConfigurationDomDocumentMapping*(contextConfigurationInterface: ContextConfigurationInterface): ContextConfigurationDomDocumentMapping =
    result = jnewNamed(ContextConfigurationDomDocumentMapping(), "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping")
    initContextConfigurationDomDocumentMapping(result, contextConfigurationInterface)

method toXmlDoc*(this: ContextConfigurationDomDocumentMapping): Document {.discardable.} =
        var document: Document = DomDocumentHelper.create()
        var node: Node = newContextConfigurationView(this.contextConfigurationInterface).toXmlNode(document)
        document.appendChild(node)
        return document

method toDomDocumentString*(this: ContextConfigurationDomDocumentMapping): string {.base, discardable.} =
        return XmlDocumentHelper.toString(this.toXmlDoc())

