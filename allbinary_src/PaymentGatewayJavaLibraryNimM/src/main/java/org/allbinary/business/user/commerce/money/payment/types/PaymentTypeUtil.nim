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
# package org.allbinary.business.user.commerce.money.payment.types

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentType as PaymentTypeModule
export PaymentTypeModule

type
    PaymentTypeUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        PAYMENTGATEWAYFILEPATHSTRING*: string
        SHIPPINGMETHODSFILENAME*: string
        defaultName*: string
        paymentTypeVector*: BasicArrayList

proc newPaymentTypeUtil*(): PaymentTypeUtil
proc initPaymentTypeUtil*(this: PaymentTypeUtil)
proc getInstance*(t: typedesc[PaymentTypeUtil]): PaymentTypeUtil {.discardable.}
method add*(this: PaymentTypeUtil, paymentType: PaymentType) {.base.}
method get*(this: PaymentTypeUtil, paymentTypeString: string): PaymentType {.base, discardable.}
method initDefault*(this: PaymentTypeUtil, storeName: string) {.base.}
method getDefault*(this: PaymentTypeUtil, storeName: string): PaymentType {.base, discardable.}
method isContain*(this: PaymentTypeUtil, paymentType: PaymentType): bool {.base, discardable.}
method difference*(this: PaymentTypeUtil, a_PaymentTypeVector: BasicArrayList): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewaysData as PaymentGatewaysDataModule
export PaymentGatewaysDataModule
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
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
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

var PaymentTypeUtil_instanceValue: PaymentTypeUtil
var PaymentTypeUtil_instanceSet = false
var PaymentTypeUtil_instanceFailed = false
proc instance*(t: typedesc[PaymentTypeUtil]): PaymentTypeUtil =
    when defined(jClinits):
        if jStaticBlockFailed("PaymentTypeUtil"):
            raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTypeUtil")
    if not PaymentTypeUtil_instanceSet:
        PaymentTypeUtil_instanceSet = true
        try:
            PaymentTypeUtil_instanceValue = newPaymentTypeUtil()
        except JException:
            PaymentTypeUtil_instanceFailed = true
            raise
    elif PaymentTypeUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTypeUtil")
    PaymentTypeUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentTypeUtil(this: PaymentTypeUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.SHIPPINGMETHODSFILENAME = "paymentGatewayTypes.xml"
    this.defaultName = ""
    this.paymentTypeVector = newBasicArrayListD()
    discard

# Java initializer: call it from the static field getters or the init proc
proc staticInitializerPaymentTypeUtil() =
        discard
jStaticBlock("PaymentTypeUtil"):
    staticInitializerPaymentTypeUtil()


proc getInstance*(t: typedesc[PaymentTypeUtil]): PaymentTypeUtil {.discardable.} =
        return PaymentTypeUtil.instance

proc initPaymentTypeUtil*(this: PaymentTypeUtil) =
        this.initFieldsPaymentTypeUtil()
        let stringBuffer: StringMaker = newStringMaker()
        let sep: string = AbPathData.getInstance().SEPARATOR
        stringBuffer.append(sep)
        stringBuffer.append("generic")
        stringBuffer.append(sep)
        stringBuffer.append("user")
        stringBuffer.append(sep)
        stringBuffer.append("commerce")
        stringBuffer.append(sep)
        stringBuffer.append("money")
        stringBuffer.append(sep)
        stringBuffer.append("payment")
        stringBuffer.append(sep)
        stringBuffer.append("gateway")
        stringBuffer.append(sep)
        this.PAYMENTGATEWAYFILEPATHSTRING = stringBuffer.toString()

proc newPaymentTypeUtil*(): PaymentTypeUtil =
    result = jnewNamed(PaymentTypeUtil(), "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil")
    initPaymentTypeUtil(result)

method add*(this: PaymentTypeUtil, paymentType: PaymentType) {.base.} =
        this.paymentTypeVector.add(paymentType)

method get*(this: PaymentTypeUtil, paymentTypeString: string): PaymentType {.base, discardable.} =
        var size: int32 = this.paymentTypeVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var paymentType: PaymentType = PaymentType(JObject(this.paymentTypeVector.get(i)))
                if paymentType.getBasicPaymentType().getName().compareTo(paymentTypeString) == 0:
                    return paymentType
        raise newJException("Exception", jstr("Unknown PaymentType: ") & jstr(paymentTypeString))

method initDefault*(this: PaymentTypeUtil, storeName: string) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
            this.logUtil.putF(jstr("initDefault Payment: ") & jstr(this.defaultName), this, "initDefault")
        if StringValidationUtil.getInstance().isEmpty(this.defaultName):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
            stringBuffer.append(storeName)
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            stringBuffer.append(this.PAYMENTGATEWAYFILEPATHSTRING)
            var abPath: AbPath = AbPath(JObject(newAbPath(stringBuffer.toString(), this.SHIPPINGMETHODSFILENAME)))
            var data: string = newCryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(abPath)
            var document: Document = DomDocumentHelper.create(data)
            var nodeList: NodeList = document.getElementsByTagName(PaymentGatewaysData.NAME)
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var node: Node = nodeList.item(index)
                    var defaultPaymentGatewayNode: Node = DomSearchHelper.getNode(EntryData.getInstance().DEFAULT, node.getChildNodes())
                    var defaultPaymentGatewayNodeValue: string = DomNodeHelper.getTextNodeValue(defaultPaymentGatewayNode)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                        this.logUtil.putF(jstr("DefaultPaymentGatewayNodeValue: ") & jstr(defaultPaymentGatewayNodeValue), this, "initDefault")
                    if (not StringValidationUtil.getInstance().isEmpty(defaultPaymentGatewayNodeValue)):
                        this.defaultName = defaultPaymentGatewayNodeValue

method getDefault*(this: PaymentTypeUtil, storeName: string): PaymentType {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
            this.logUtil.putF(this.commonStrings.START, this, "getDefault")
        this.initDefault(storeName)
        if (not StringValidationUtil.getInstance().isEmpty(this.defaultName)):
            return this.get(this.defaultName)
        raise newJException("Exception", jstr("No Default: ") & jstr(this.defaultName))

method isContain*(this: PaymentTypeUtil, paymentType: PaymentType): bool {.base, discardable.} =
        return this.paymentTypeVector.contains(paymentType)

method difference*(this: PaymentTypeUtil, a_PaymentTypeVector: BasicArrayList): BasicArrayList {.base, discardable.} =
        var diff: BasicArrayList = newBasicArrayListD()
        var size: int32 = this.paymentTypeVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var paymentType: PaymentType = PaymentType(JObject(this.paymentTypeVector.get(i)))
                if (not a_PaymentTypeVector.contains(paymentType)):
                    diff.add(paymentType)
        return diff

when defined(jStaticCheck):
    proc jStaticCheckPaymentTypeUtil() {.used.} =
        discard PaymentTypeUtil.getInstance()
        discard PaymentTypeUtil.instance


when defined(jClinits):
    proc jclinitPaymentTypeUtil*() =
        discard PaymentTypeUtil.instance


