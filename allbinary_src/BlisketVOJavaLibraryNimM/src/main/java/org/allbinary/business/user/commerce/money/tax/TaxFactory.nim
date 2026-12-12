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
# package org.allbinary.business.user.commerce.money.tax

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/money/tax/modules/TaxModuleInterface as TaxModuleInterfaceModule
export TaxModuleInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    TaxFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        TAXATIONFILENAME*: string

proc newTaxFactory*(): TaxFactory
proc initTaxFactory*(this: TaxFactory)
proc getInstance*(t: typedesc[TaxFactory]): TaxFactory {.discardable.}
method getInstance*(this: TaxFactory, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): TaxModuleInterface {.base, discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/user/commerce/money/tax/components/TaxData as TaxDataModule
export TaxDataModule
import org/allbinary/business/user/commerce/money/tax/modules/SimpleStateTaxModule as SimpleStateTaxModuleModule
export SimpleStateTaxModuleModule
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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TaxFactory_instanceValue: TaxFactory
var TaxFactory_instanceSet = false
var TaxFactory_instanceFailed = false
proc instance*(t: typedesc[TaxFactory]): TaxFactory =
    if not TaxFactory_instanceSet:
        TaxFactory_instanceSet = true
        try:
            TaxFactory_instanceValue = newTaxFactory()
        except JException:
            TaxFactory_instanceFailed = true
            raise
    elif TaxFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TaxFactory")
    TaxFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTaxFactory(this: TaxFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.TAXATIONFILENAME = "taxationMethod.xml"
    discard

proc getInstance*(t: typedesc[TaxFactory]): TaxFactory {.discardable.} =
        return TaxFactory.instance

proc initTaxFactory*(this: TaxFactory) =
        this.initFieldsTaxFactory()
        discard

proc newTaxFactory*(): TaxFactory =
    result = jnewNamed(TaxFactory(), "org.allbinary.business.user.commerce.money.tax.TaxFactory")
    initTaxFactory(result)

method getInstance*(this: TaxFactory, abeClientInformation: AbeClientInformationInterface, storeFrontInterface: StoreFrontInterface): TaxModuleInterface {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface.getName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append("generic")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append("taxes")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        let abPath: AbPath = newAbPath(stringBuffer.toString(), this.TAXATIONFILENAME)
        let transformInfoObjectConfigData: TransformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance()
        let data: string = newCryptFileReader(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION).get(abPath)
        let document: Document = DomDocumentHelper.create(data)
        let taxNameNodeList: NodeList = document.getElementsByTagName(TaxData.NAME)
        block:
            var index: int32 = 0
            while index < taxNameNodeList.getLength():
                defer: index = index +% 1
                let node: Node = taxNameNodeList.item(index)
                let nodeList: NodeList = node.getChildNodes()
                if (not jIsNil(nodeList)):
                    let classNameNode: Node = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList)
                    if (not jIsNil(classNameNode)):
                        let className: string = DomNodeHelper.getTextNodeValue(classNameNode)
                        return TaxModuleInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, className)))
                    else:
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX):
                            this.logUtil.putF("Class Node Null", this, this.commonStrings.GET_INSTANCE)
                else:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX):
                        this.logUtil.putF("Tax Name Node Node Children", this, this.commonStrings.GET_INSTANCE)
        return TaxModuleInterface(JObject(newSimpleStateTaxModule()))

when defined(jStaticCheck):
    proc jStaticCheckTaxFactory() {.used.} =
        discard TaxFactory.getInstance()
        discard TaxFactory.instance


when defined(jClinits):
    proc jclinitTaxFactory*() =
        discard TaxFactory.instance


