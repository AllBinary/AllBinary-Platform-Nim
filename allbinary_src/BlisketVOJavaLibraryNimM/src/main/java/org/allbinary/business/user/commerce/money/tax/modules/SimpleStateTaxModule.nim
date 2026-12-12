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
# package org.allbinary.business.user.commerce.money.tax.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Float as FloatModule
export FloatModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/user/commerce/money/tax/modules/TaxModuleInterface as TaxModuleInterfaceModule
export TaxModuleInterfaceModule

type
    SimpleStateTaxModule* = ref object of TaxModuleInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        streetAddress*: StreetAddress
        storeFrontInterface*: StoreFrontInterface
        ALL*: string
        STATETAXPATH*: string
        STATETAXFILE*: string
        document*: Document

proc newSimpleStateTaxModule*(): SimpleStateTaxModule
proc initSimpleStateTaxModule*(this: SimpleStateTaxModule)
method getTaxRate*(this: SimpleStateTaxModule, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): float32 {.discardable.}
method isValid*(this: SimpleStateTaxModule, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): bool {.discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/business/user/commerce/money/tax/components/TaxData as TaxDataModule
export TaxDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsSimpleStateTaxModule(this: SimpleStateTaxModule) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    this.ALL = CommonPhoneStrings.getInstance().STAR
    this.STATETAXPATH = "/generic/taxes/"
    this.STATETAXFILE = "stateTaxation.xml"
    
    discard

proc initSimpleStateTaxModule*(this: SimpleStateTaxModule) =
        this.initFieldsSimpleStateTaxModule()
        discard

proc newSimpleStateTaxModule*(): SimpleStateTaxModule =
    result = jnewNamed(SimpleStateTaxModule(), "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule")
    initSimpleStateTaxModule(result)

method getTaxRate*(this: SimpleStateTaxModule, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): float32 {.discardable.} =
        this.streetAddress = streetAddress
        this.storeFrontInterface = storeFrontInterface
        var fileAbPath: AbPath = newAbPath(jstr(jstr(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)) & jstr(this.storeFrontInterface.getName())) & jstr(this.STATETAXPATH), this.STATETAXFILE)
        var data: string = newCryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath)
        this.document = DomDocumentHelper.create(data)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX):
            this.logUtil.putF(jstr("Tax Doc: ") & jstr(XmlDocumentHelper.toString(this.document)), this, "getTaxRate")
        var state: string = this.streetAddress.getState()
        var country: string = this.streetAddress.getCountry()
        state = jToUpperCase(state)
        var nodeList: NodeList = this.document.getElementsByTagName(TaxData.NAME)
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                var taxNodeChildren: NodeList = node.getChildNodes()
                var streetAddressNode: Node = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren)
                var taxableStreetAddress: StreetAddress = newStreetAddress(streetAddressNode)
                var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
                if (not stringValidationUtil.isEmpty(country)) and (not stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())) and jCompareTo(country, taxableStreetAddress.getCountry()) == 0:
                    if (not jIsNil(state)) and (not jIsNil(taxableStreetAddress.getState())) and jCompareTo(state, taxableStreetAddress.getState()) == 0:
                        var rateNode: Node = DomSearchHelper.getNode(TaxData.RATE, taxNodeChildren)
                        var taxRate: string = DomNodeHelper.getTextNodeValue(rateNode)
                        var taxRateFloat: float32 = jParseDouble(taxRate).floatValue() * .01
                        return taxRateFloat
        return 0

method isValid*(this: SimpleStateTaxModule, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): bool {.discardable.} =
        try:
            this.streetAddress = streetAddress
            this.storeFrontInterface = storeFrontInterface
            var fileAbPath: AbPath = newAbPath(jstr(jstr(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)) & jstr(this.storeFrontInterface.getName())) & jstr(this.STATETAXPATH), this.STATETAXFILE)
            var data: string = newCryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(fileAbPath)
            this.document = DomDocumentHelper.create(data)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX):
                this.logUtil.putF(jstr("Tax Doc: ") & jstr(XmlDocumentHelper.toString(this.document)), this, this.commonStrings.IS_VALID)
            var country: string = this.streetAddress.getCountry()
            var rootNode: Node = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0)
            var nodeList: NodeList = this.document.getElementsByTagName(TaxData.NAME)
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var node: Node = nodeList.item(index)
                    var taxNodeChildren: NodeList = node.getChildNodes()
                    var streetAddressNode: Node = DomSearchHelper.getNode(StreetAddressData.NAME, taxNodeChildren)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAX):
                        let stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("StreetAddress Node: ")
                        stringBuffer.append(streetAddressNode.getNodeName())
                        stringBuffer.append(" Value: ")
                        stringBuffer.append(streetAddressNode.getNodeValue())
                        stringBuffer.append(" Number Of Children: ")
                        stringBuffer.appendint(int32(streetAddressNode.getChildNodes().getLength()))
                        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                    var taxableStreetAddress: StreetAddress = newStreetAddress(streetAddressNode)
                    var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
                    if (not stringValidationUtil.isEmpty(country)) and (not stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())) and taxableStreetAddress.getCountry().compareTo(this.ALL) == 0:
                        return true
                    if (not stringValidationUtil.isEmpty(country)) and (not stringValidationUtil.isEmpty(taxableStreetAddress.getCountry())) and jCompareTo(country, taxableStreetAddress.getCountry()) == 0:
                        var state: string = this.streetAddress.getState()
                        if (not jIsNil(state)):
                            return true
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

