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
# package org.allbinary.business.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule

type
    Payment* = ref object of PaymentInterface
        name*: string
        expiration*: string
        encryption*: string
        number*: string
        id*: string
        `type`*: string
        tenderType*: string
        transactionType*: string
        aba*: string
        account*: string
        accountType*: string
        authorizationCode*: string
        checkNumber*: string
        checkType*: string
        driversLicense*: string
        magneticInkCheckReader*: string
        isDefault*: bool

converter jAsDomNodeInterface*(value: Payment): DomNodeInterface = cast[DomNodeInterface](value)
proc newPayment*(payment: HashMap): Payment
proc newPayment*(request: ServletRequest): Payment
proc newPayment*(): Payment
proc initPayment*(this: Payment, payment: HashMap)
proc initPayment*(this: Payment, request: ServletRequest)
proc initPayment*(this: Payment)
method isValid*(this: Payment): bool {.base, discardable.}
method setTenderType*(this: Payment, value: string) {.base.}
method setTransactionType*(this: Payment, value: string) {.base.}
method setAuthorizationCode*(this: Payment, value: string) {.base.}
method setCheckType*(this: Payment, value: string) {.base.}
method setCheckNumber*(this: Payment, value: string) {.base.}
method setDriversLicense*(this: Payment, value: string) {.base.}
method setMagneticInkCheckReader*(this: Payment, value: string) {.base.}
method setAba*(this: Payment, value: string) {.base.}
method setAccountType*(this: Payment, value: string) {.base.}
method setName*(this: Payment, value: string)
method setType*(this: Payment, value: string)
method setExpiration*(this: Payment, value: string)
method setNumber*(this: Payment, value: string)
method getId*(this: Payment): string {.discardable.}
method getName*(this: Payment): string {.discardable.}
method getType*(this: Payment): string {.discardable.}
method getExpiration*(this: Payment): string {.discardable.}
method getEncryption*(this: Payment): string {.discardable.}
method getNumber*(this: Payment): string {.discardable.}
method getTenderType*(this: Payment): string {.base, discardable.}
method getTransactionType*(this: Payment): string {.base, discardable.}
method getAba*(this: Payment): string {.base, discardable.}
method getAccount*(this: Payment): string {.base, discardable.}
method getAccountType*(this: Payment): string {.base, discardable.}
method getAuthorizationCode*(this: Payment): string {.base, discardable.}
method getCheckNumber*(this: Payment): string {.base, discardable.}
method getCheckType*(this: Payment): string {.base, discardable.}
method getDriversLicense*(this: Payment): string {.base, discardable.}
method getMagneticInkCheckReader*(this: Payment): string {.base, discardable.}
method getLastFour*(this: Payment): string {.discardable.}
method isDefault*(this: Payment): bool {.discardable.}
method toHashMap*(this: Payment): HashMap {.base, discardable.}
method toXmlNode*(this: Payment, document: Document): Node {.base, discardable.}
method toXmlDoc*(this: Payment): Document {.base, discardable.}
method view*(this: Payment): string {.base, discardable.}
method toValidationInfoDoc*(this: Payment): Document {.base, discardable.}
method toValidationInfoNode*(this: Payment, document: Document): Node {.base, discardable.}
method validationInfo*(this: Payment): string {.base, discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/user/commerce/money/payment/types/CreditCardType as CreditCardTypeModule
export CreditCardTypeModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule


# Java field initializers run after the base initializer
proc initFieldsPayment(this: Payment) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.isDefault = false
    discard

proc initPayment*(this: Payment, payment: HashMap) =
        this.initFieldsPayment()
        this.name = jCastString(payment.get(PaymentData.NAME))
        this.`type` = jCastString(payment.get(PaymentData.TYPE))
        this.expiration = jCastString(payment.get(PaymentData.EXPIRATION))
        this.encryption = jCastString(payment.get(EntryData.getInstance().ENCRYPTION))
        this.number = jCastString(newSuperCrypt(this.encryption.intValue()).decrypt(jCastString(payment.get(PaymentData.NUMBERStatic))))
        this.id = jCastString(payment.get(PaymentData.ID))
        var def: string = jCastString(payment.get(EntryData.getInstance().DEFAULT))
        if (not jIsNil(def)) and jCompareTo(def, EntryData.getInstance().DEFAULT) == 0:
            this.isDefault = true
            discard
        else:
            this.isDefault = false
        this.tenderType = jCastString(payment.get(PaymentData.TENDERTYPE))
        this.transactionType = jCastString(payment.get(PaymentData.TRANSACTIONTYPE))
        this.aba = jCastString(payment.get(PaymentData.ABA))
        this.account = jCastString(payment.get(PaymentData.ACCOUNT))
        this.accountType = jCastString(payment.get(PaymentData.ACCOUNTTYPE))
        this.authorizationCode = jCastString(payment.get(PaymentData.AUTHORIZATIONCODE))
        this.checkNumber = jCastString(payment.get(PaymentData.CHECKNUMBER))
        this.checkType = jCastString(payment.get(PaymentData.CHECKTYPE))
        this.driversLicense = jCastString(payment.get(PaymentData.DRIVERSLICENSE))
        this.magneticInkCheckReader = jCastString(payment.get(PaymentData.MAGNETICINKCHECKREADER))

proc newPayment*(payment: HashMap): Payment =
    result = jnewNamed(Payment(), "org.allbinary.business.user.commerce.money.payment.Payment")
    initPayment(result, payment)

proc initPayment*(this: Payment, request: ServletRequest) =
        this.initFieldsPayment()
        this.name = request.getParameter(PaymentData.NAME)
        this.`type` = request.getParameter(PaymentData.TYPE)
        this.expiration = request.getParameter(PaymentData.EXPIRATION)
        this.number = request.getParameter(PaymentData.NUMBERStatic)
        this.tenderType = request.getParameter(PaymentData.TENDERTYPE)
        this.transactionType = request.getParameter(PaymentData.TRANSACTIONTYPE)
        this.aba = request.getParameter(PaymentData.ABA)
        this.account = request.getParameter(PaymentData.ACCOUNT)
        this.accountType = request.getParameter(PaymentData.ACCOUNTTYPE)
        this.authorizationCode = request.getParameter(PaymentData.AUTHORIZATIONCODE)
        this.checkNumber = request.getParameter(PaymentData.CHECKNUMBER)
        this.checkType = request.getParameter(PaymentData.CHECKTYPE)
        this.driversLicense = request.getParameter(PaymentData.DRIVERSLICENSE)
        this.magneticInkCheckReader = request.getParameter(PaymentData.MAGNETICINKCHECKREADER)

proc newPayment*(request: ServletRequest): Payment =
    result = jnewNamed(Payment(), "org.allbinary.business.user.commerce.money.payment.Payment")
    initPayment(result, request)

proc initPayment*(this: Payment) =
        this.initFieldsPayment()
        discard

proc newPayment*(): Payment =
    result = jnewNamed(Payment(), "org.allbinary.business.user.commerce.money.payment.Payment")
    initPayment(result)

method isValid*(this: Payment): bool {.base, discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        var aFalse: bool = false
        if (jIsNil(this.name)) or jCompareTo(this.name, stringUtil.EMPTY_STRING) == 0:
            return aFalse
        if (jIsNil(this.`type`)) or jCompareTo(this.`type`, stringUtil.EMPTY_STRING) == 0:
            return aFalse
        if (jIsNil(this.expiration)) or jCompareTo(this.expiration, stringUtil.EMPTY_STRING) == 0:
            return aFalse
        if (jIsNil(this.number)) or jCompareTo(this.number, stringUtil.EMPTY_STRING) == 0:
            return aFalse
        if jLength(this.number) > CreditCardType.MAXLEN:
            return aFalse
        return true

method setTenderType*(this: Payment, value: string) {.base.} =
        this.tenderType = value

method setTransactionType*(this: Payment, value: string) {.base.} =
        this.transactionType = value

method setAuthorizationCode*(this: Payment, value: string) {.base.} =
        this.authorizationCode = value

method setCheckType*(this: Payment, value: string) {.base.} =
        this.checkType = value

method setCheckNumber*(this: Payment, value: string) {.base.} =
        this.checkNumber = value

method setDriversLicense*(this: Payment, value: string) {.base.} =
        this.driversLicense = value

method setMagneticInkCheckReader*(this: Payment, value: string) {.base.} =
        this.magneticInkCheckReader = value

method setAba*(this: Payment, value: string) {.base.} =
        this.aba = value

method setAccountType*(this: Payment, value: string) {.base.} =
        this.accountType = value

method setName*(this: Payment, value: string) =
        this.name = value

method setType*(this: Payment, value: string) =
        this.`type` = value

method setExpiration*(this: Payment, value: string) =
        this.expiration = value

method setNumber*(this: Payment, value: string) =
        this.number = value

method getId*(this: Payment): string {.discardable.} =
        return this.id

method getName*(this: Payment): string {.discardable.} =
        return this.name

method getType*(this: Payment): string {.discardable.} =
        return this.`type`

method getExpiration*(this: Payment): string {.discardable.} =
        return this.expiration

method getEncryption*(this: Payment): string {.discardable.} =
        return this.encryption

method getNumber*(this: Payment): string {.discardable.} =
        return this.number

method getTenderType*(this: Payment): string {.base, discardable.} =
        return this.tenderType

method getTransactionType*(this: Payment): string {.base, discardable.} =
        return this.transactionType

method getAba*(this: Payment): string {.base, discardable.} =
        return this.aba

method getAccount*(this: Payment): string {.base, discardable.} =
        return this.account

method getAccountType*(this: Payment): string {.base, discardable.} =
        return this.accountType

method getAuthorizationCode*(this: Payment): string {.base, discardable.} =
        return this.authorizationCode

method getCheckNumber*(this: Payment): string {.base, discardable.} =
        return this.checkNumber

method getCheckType*(this: Payment): string {.base, discardable.} =
        return this.checkType

method getDriversLicense*(this: Payment): string {.base, discardable.} =
        return this.driversLicense

method getMagneticInkCheckReader*(this: Payment): string {.base, discardable.} =
        return this.magneticInkCheckReader

method getLastFour*(this: Payment): string {.discardable.} =
        if jLength(this.number) > PaymentData.MIN and jLength(this.number) <= PaymentData.MAX:
            return jSubstring(this.number, jLength(this.number) -% 4)
        else:
            return "Invalid #"

method isDefault*(this: Payment): bool {.discardable.} =
        return this.isDefault

method toHashMap*(this: Payment): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(PaymentData.NAME, this.name)
        hashMap.put(PaymentData.TYPE, this.`type`)
        hashMap.put(PaymentData.EXPIRATION, this.expiration)
        hashMap.put(PaymentData.NUMBERStatic, this.getLastFour())
        hashMap.put(PaymentData.TENDERTYPE, this.tenderType)
        hashMap.put(PaymentData.TRANSACTIONTYPE, this.transactionType)
        hashMap.put(PaymentData.ABA, this.aba)
        hashMap.put(PaymentData.ACCOUNT, this.account)
        hashMap.put(PaymentData.ACCOUNTTYPE, this.accountType)
        hashMap.put(PaymentData.AUTHORIZATIONCODE, this.authorizationCode)
        hashMap.put(PaymentData.CHECKNUMBER, this.checkNumber)
        hashMap.put(PaymentData.DRIVERSLICENSE, this.driversLicense)
        hashMap.put(PaymentData.MAGNETICINKCHECKREADER, this.magneticInkCheckReader)
        if this.isDefault:
            hashMap.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
            discard
        else:
            hashMap.put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING)
        return hashMap

method toXmlNode*(this: Payment, document: Document): Node {.base, discardable.} =
        var hashMap: HashMap = this.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, PaymentData.PAYMENT, hashMap)
        return node

method toXmlDoc*(this: Payment): Document {.base, discardable.} =
        return nil

method view*(this: Payment): string {.base, discardable.} =
        return ""

method toValidationInfoDoc*(this: Payment): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: Payment, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: Payment): string {.base, discardable.} =
        return ""

