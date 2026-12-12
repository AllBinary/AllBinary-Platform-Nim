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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule

type
    ContextConfigurationInterfaceFactory* = ref object of JObject

proc newContextConfigurationInterfaceFactory*(): ContextConfigurationInterfaceFactory
proc initContextConfigurationInterfaceFactory*(this: ContextConfigurationInterfaceFactory)
proc getInstance*(t: typedesc[ContextConfigurationInterfaceFactory]): ContextConfigurationInterfaceFactory {.discardable.}
method getInstance*(this: ContextConfigurationInterfaceFactory, document: Document): ContextConfigurationInterface {.base, discardable.}
method getInstance*(this: ContextConfigurationInterfaceFactory, contextName: string): ContextConfigurationInterface {.base, discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/configuration/ContextConfigurationData as ContextConfigurationDataModule
export ContextConfigurationDataModule
import org/allbinary/business/context/configuration/ContextConfigurationView as ContextConfigurationViewModule
export ContextConfigurationViewModule
import org/allbinary/business/context/configuration/ContextConfigurationPathUtil as ContextConfigurationPathUtilModule
export ContextConfigurationPathUtilModule

var ContextConfigurationInterfaceFactory_instanceValue: ContextConfigurationInterfaceFactory
var ContextConfigurationInterfaceFactory_instanceSet = false
var ContextConfigurationInterfaceFactory_instanceFailed = false
proc instance*(t: typedesc[ContextConfigurationInterfaceFactory]): ContextConfigurationInterfaceFactory =
    if not ContextConfigurationInterfaceFactory_instanceSet:
        ContextConfigurationInterfaceFactory_instanceSet = true
        try:
            ContextConfigurationInterfaceFactory_instanceValue = newContextConfigurationInterfaceFactory()
        except JException:
            ContextConfigurationInterfaceFactory_instanceFailed = true
            raise
    elif ContextConfigurationInterfaceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ContextConfigurationInterfaceFactory")
    ContextConfigurationInterfaceFactory_instanceValue


proc getInstance*(t: typedesc[ContextConfigurationInterfaceFactory]): ContextConfigurationInterfaceFactory {.discardable.} =
        return ContextConfigurationInterfaceFactory.instance

proc initContextConfigurationInterfaceFactory*(this: ContextConfigurationInterfaceFactory) =
        discard
        discard

proc newContextConfigurationInterfaceFactory*(): ContextConfigurationInterfaceFactory =
    result = jnewNamed(ContextConfigurationInterfaceFactory(), "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory")
    initContextConfigurationInterfaceFactory(result)

method getInstance*(this: ContextConfigurationInterfaceFactory, document: Document): ContextConfigurationInterface {.base, discardable.} =
        let contextConfigurationData: ContextConfigurationData = ContextConfigurationData.getInstance()
        let contextConfigurationNode: Node = DomSearchHelper.getNode(contextConfigurationData.NAME, document.getChildNodes())
        return ContextConfigurationInterface(JObject(newContextConfigurationView(contextConfigurationNode).getContextConfigurationInterface()))

method getInstance*(this: ContextConfigurationInterfaceFactory, contextName: string): ContextConfigurationInterface {.base, discardable.} =
        let abPath: AbPath = ContextConfigurationPathUtil.getAbPath(contextName)
        let contextConfigurationData: ContextConfigurationData = ContextConfigurationData.getInstance()
        let documentString: string = newCryptFileReader(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION).get(abPath)
        let document: Document = DomDocumentHelper.create(documentString)
        return this.getInstance(document)

when defined(jStaticCheck):
    proc jStaticCheckContextConfigurationInterfaceFactory() {.used.} =
        discard ContextConfigurationInterfaceFactory.getInstance()
        discard ContextConfigurationInterfaceFactory.instance


when defined(jClinits):
    proc jclinitContextConfigurationInterfaceFactory*() =
        discard ContextConfigurationInterfaceFactory.instance


