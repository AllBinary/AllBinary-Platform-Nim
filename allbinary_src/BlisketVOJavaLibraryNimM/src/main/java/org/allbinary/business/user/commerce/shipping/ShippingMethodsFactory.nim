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
# package org.allbinary.business.user.commerce.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    ShippingMethodsFactory* = ref object of JObject
        defaultShippingMethodInterface*: ShippingInterface
        document*: Document
        shippingVector*: BasicArrayList

proc newShippingMethodsFactory*(abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): ShippingMethodsFactory
proc initShippingMethodsFactory*(this: ShippingMethodsFactory, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface)
method getInstance*(this: ShippingMethodsFactory): BasicArrayList {.base, discardable.}
method getDefaultInstance*(this: ShippingMethodsFactory): ShippingInterface {.base, discardable.}

var ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEValue: string
var ShippingMethodsFactory_SHIPPINGMETHODSFILENAMESet = false
var ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEFailed = false
proc SHIPPINGMETHODSFILENAME*(t: typedesc[ShippingMethodsFactory]): string =
    when defined(jClinits):
        if jStaticBlockFailed("ShippingMethodsFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsFactory")
    if not ShippingMethodsFactory_SHIPPINGMETHODSFILENAMESet:
        ShippingMethodsFactory_SHIPPINGMETHODSFILENAMESet = true
        try:
            ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEValue = "shippingMethods.xml"
        except JException:
            ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEFailed = true
            raise
    elif ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsFactory")
    ShippingMethodsFactory_SHIPPINGMETHODSFILENAMEValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/user/commerce/shipping/modules/BasicWeightShippingModuleView as BasicWeightShippingModuleViewModule
export BasicWeightShippingModuleViewModule
import org/allbinary/business/user/commerce/shipping/modules/NoShippingModuleView as NoShippingModuleViewModule
export NoShippingModuleViewModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodsData as ShippingMethodsDataModule
export ShippingMethodsDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule

var ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGValue: string
var ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGSet = false
var ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGFailed = false
proc SHIPPINGMETHODSFILEPATHSTRING*(t: typedesc[ShippingMethodsFactory]): string =
    when defined(jClinits):
        if jStaticBlockFailed("ShippingMethodsFactory"):
            raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsFactory")
    if not ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGSet:
        ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGSet = true
        try:
            ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGValue = ""
        except JException:
            ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGFailed = true
            raise
    elif ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsFactory")
    ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGValue
proc `SHIPPINGMETHODSFILEPATHSTRING=`*(t: typedesc[ShippingMethodsFactory], value: string) =
    ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGSet = true
    ShippingMethodsFactory_SHIPPINGMETHODSFILEPATHSTRINGValue = value


# Java field initializers run after the base initializer
proc initFieldsShippingMethodsFactory(this: ShippingMethodsFactory) =
    
    
    
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerShippingMethodsFactory() =
        let stringBuffer: StringMaker = newStringMaker()
        let sep: string = AbPathData.getInstance().SEPARATOR
        stringBuffer.append(sep)
        stringBuffer.append("generic")
        stringBuffer.append(sep)
        stringBuffer.append("shipping")
        stringBuffer.append(sep)
        ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = stringBuffer.toString()
jStaticBlock("ShippingMethodsFactory"):
    staticInitializerShippingMethodsFactory()


proc initShippingMethodsFactory*(this: ShippingMethodsFactory, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsShippingMethodsFactory()
        let stringBuffer: StringMaker = newStringMaker()
        let sep: string = AbPathData.getInstance().SEPARATOR
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface.getName())
        stringBuffer.append(sep)
        stringBuffer.append(ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
        let abPath: AbPath = AbPath(JObject(newAbPath(stringBuffer.toString(), ShippingMethodsFactory.SHIPPINGMETHODSFILENAME)))
        let data: string = newCryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(abPath)
        this.document = DomDocumentHelper.create(data)
        this.shippingVector = newBasicArrayListD()
        let nodeList: NodeList = this.document.getElementsByTagName(ShippingMethodsData.NAME)
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                let node: Node = nodeList.item(index)
                let shippingMethodNodeChildren: NodeList = node.getChildNodes()
                let shippingMethodNameNode: Node = DomSearchHelper.getNode(ShippingMethodData.NAME, shippingMethodNodeChildren)
                let classNameNode: Node = DomSearchHelper.getNode(DynamicObjectData.NAME, shippingMethodNameNode.getChildNodes())
                let shippingMethodClassName: string = DomNodeHelper.getTextNodeValue(classNameNode)
                let shippingMethodInterface: ShippingInterface = ShippingInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, shippingMethodClassName)))
                this.shippingVector.add(shippingMethodInterface)
                let defaultShippingMethodNameNode: Node = DomSearchHelper.getNode(ShippingMethodData.DEFAULT, shippingMethodNameNode.getChildNodes())
                let defaultShippingMethodNameNodeValue: string = DomNodeHelper.getTextNodeValue(defaultShippingMethodNameNode)
                if (not jIsNil(defaultShippingMethodNameNodeValue)) and jCompareTo(defaultShippingMethodNameNodeValue, ShippingMethodData.DEFAULT) == 0:
                    this.defaultShippingMethodInterface = shippingMethodInterface
        if this.shippingVector.size() < 1:
            this.defaultShippingMethodInterface = newBasicWeightShippingModuleView()
            this.shippingVector.add(this.defaultShippingMethodInterface)
            this.shippingVector.add(newNoShippingModuleView())

proc newShippingMethodsFactory*(abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): ShippingMethodsFactory =
    result = jnewNamed(ShippingMethodsFactory(), "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory")
    initShippingMethodsFactory(result, abeClientInformation, storeFrontInterface)

method getInstance*(this: ShippingMethodsFactory): BasicArrayList {.base, discardable.} =
        return this.shippingVector

method getDefaultInstance*(this: ShippingMethodsFactory): ShippingInterface {.base, discardable.} =
        return this.defaultShippingMethodInterface

when defined(jStaticCheck):
    proc jStaticCheckShippingMethodsFactory() {.used.} =
        discard ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING


when defined(jClinits):
    proc jclinitShippingMethodsFactory*() =
        discard ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING


