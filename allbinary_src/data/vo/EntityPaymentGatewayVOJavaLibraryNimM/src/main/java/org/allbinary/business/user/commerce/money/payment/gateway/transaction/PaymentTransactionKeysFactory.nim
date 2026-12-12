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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionKeys as PaymentTransactionKeysModule
export PaymentTransactionKeysModule

type
    PaymentTransactionKeysFactory* = ref object of JObject
        TRXTYPE*: PaymentTransactionKeys
        TENDER*: PaymentTransactionKeys
        ACCT*: PaymentTransactionKeys
        EXPDATE*: PaymentTransactionKeys
        AMT*: PaymentTransactionKeys
        AUTHCODE*: PaymentTransactionKeys
        MICR*: PaymentTransactionKeys
        CHECKNUM*: PaymentTransactionKeys
        NAME*: PaymentTransactionKeys
        STREET*: PaymentTransactionKeys
        CITY*: PaymentTransactionKeys
        STATE*: PaymentTransactionKeys
        ZIP*: PaymentTransactionKeys
        DL*: PaymentTransactionKeys
        EMAIL*: PaymentTransactionKeys
        COMMENT1*: PaymentTransactionKeys
        COMMENT2*: PaymentTransactionKeys
        ORIGID*: PaymentTransactionKeys
        PONUM*: PaymentTransactionKeys
        DESC*: PaymentTransactionKeys
        DESC1TO4*: PaymentTransactionKeys
        INVNUM*: PaymentTransactionKeys
        SHIPTOZIP*: PaymentTransactionKeys
        SWIPE*: PaymentTransactionKeys
        TAXAMT*: PaymentTransactionKeys
        COMMCARD*: PaymentTransactionKeys
        DUTYAMT*: PaymentTransactionKeys
        FRIEGHTAMT*: PaymentTransactionKeys
        ORDERDATE*: PaymentTransactionKeys
        TAXEXEMPT*: PaymentTransactionKeys
        COUNTRYCODE*: PaymentTransactionKeys
        CUSTCODE*: PaymentTransactionKeys
        CVV2*: PaymentTransactionKeys
        ABA*: PaymentTransactionKeys
        ACCTTYPE*: PaymentTransactionKeys
        DISCOUNT*: PaymentTransactionKeys
        FIRSTNAME*: PaymentTransactionKeys
        LASTNAME*: PaymentTransactionKeys
        SHIPFROMZIP*: PaymentTransactionKeys
        PRENOTE*: PaymentTransactionKeys
        CHKTYPE*: PaymentTransactionKeys
        DOB*: PaymentTransactionKeys
        PHONENUM*: PaymentTransactionKeys
        SS*: PaymentTransactionKeys
        COMPANYNAME*: PaymentTransactionKeys
        COUNTRY*: PaymentTransactionKeys
        FREIGHTAMT*: PaymentTransactionKeys
        SHIPTOCITY*: PaymentTransactionKeys
        SHIPTOFIRSTNAME*: PaymentTransactionKeys
        SHIPTOLASTNAME*: PaymentTransactionKeys
        SHIPTOSTATE*: PaymentTransactionKeys
        SHIPTOSTREET*: PaymentTransactionKeys
        SPECIAL1*: PaymentTransactionKeys
        SPECIAL2*: PaymentTransactionKeys
        SPECIAL3*: PaymentTransactionKeys
        PARTNER*: PaymentTransactionKeys
        VENDOR*: PaymentTransactionKeys
        USER*: PaymentTransactionKeys
        PWD*: PaymentTransactionKeys
        CHKNUM*: PaymentTransactionKeys
        AVSADDR*: PaymentTransactionKeys
        AVSZIP*: PaymentTransactionKeys
        PNREF*: PaymentTransactionKeys
        RESPMSG*: PaymentTransactionKeys
        RESULT*: PaymentTransactionKeys
        ORIGRESULT*: PaymentTransactionKeys
        STATUS*: PaymentTransactionKeys
        FRAUDCODE*: PaymentTransactionKeys
        FRAUDMSG*: PaymentTransactionKeys
        ERRCODE*: PaymentTransactionKeys
        SCORE*: PaymentTransactionKeys
        REASON1*: PaymentTransactionKeys
        REASON2*: PaymentTransactionKeys
        REASON3*: PaymentTransactionKeys
        EXCEPTION1*: PaymentTransactionKeys
        EXCEPTION2*: PaymentTransactionKeys
        EXCEPTION3*: PaymentTransactionKeys
        EXCEPTION4*: PaymentTransactionKeys
        EXCEPTION5*: PaymentTransactionKeys
        EXCEPTION6*: PaymentTransactionKeys
        EXCEPTION7*: PaymentTransactionKeys

proc newPaymentTransactionKeysFactory*(): PaymentTransactionKeysFactory
proc getInstance*(t: typedesc[PaymentTransactionKeysFactory]): PaymentTransactionKeysFactory {.discardable.}


var PaymentTransactionKeysFactory_instanceValue: PaymentTransactionKeysFactory
var PaymentTransactionKeysFactory_instanceSet = false
var PaymentTransactionKeysFactory_instanceFailed = false
proc instance*(t: typedesc[PaymentTransactionKeysFactory]): PaymentTransactionKeysFactory =
    if not PaymentTransactionKeysFactory_instanceSet:
        PaymentTransactionKeysFactory_instanceSet = true
        try:
            PaymentTransactionKeysFactory_instanceValue = newPaymentTransactionKeysFactory()
        except JException:
            PaymentTransactionKeysFactory_instanceFailed = true
            raise
    elif PaymentTransactionKeysFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionKeysFactory")
    PaymentTransactionKeysFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionKeysFactory(this: PaymentTransactionKeysFactory) =
    this.TRXTYPE = newPaymentTransactionKeys("TRXTYPE")
    this.TENDER = newPaymentTransactionKeys("TENDER")
    this.ACCT = newPaymentTransactionKeys("ACCT")
    this.EXPDATE = newPaymentTransactionKeys("EXPDATE")
    this.AMT = newPaymentTransactionKeys("AMT")
    this.AUTHCODE = newPaymentTransactionKeys("AUTHCODE")
    this.MICR = newPaymentTransactionKeys("MICR")
    this.CHECKNUM = newPaymentTransactionKeys("CHECKNUM")
    this.NAME = newPaymentTransactionKeys("NAME")
    this.STREET = newPaymentTransactionKeys("STREET")
    this.CITY = newPaymentTransactionKeys("CITY")
    this.STATE = newPaymentTransactionKeys("STATE")
    this.ZIP = newPaymentTransactionKeys("ZIP")
    this.DL = newPaymentTransactionKeys("DL")
    this.EMAIL = newPaymentTransactionKeys("EMAIL")
    this.COMMENT1 = newPaymentTransactionKeys("COMMENT1")
    this.COMMENT2 = newPaymentTransactionKeys("COMMENT2")
    this.ORIGID = newPaymentTransactionKeys("ORIGID")
    this.PONUM = newPaymentTransactionKeys("PONUM")
    this.DESC = newPaymentTransactionKeys("PaymentTransactionDESC")
    this.DESC1TO4 = newPaymentTransactionKeys("DESC1TO4")
    this.INVNUM = newPaymentTransactionKeys("INVNUM")
    this.SHIPTOZIP = newPaymentTransactionKeys("SHIPTOZIP")
    this.SWIPE = newPaymentTransactionKeys("SWIPE")
    this.TAXAMT = newPaymentTransactionKeys("TAXAMT")
    this.COMMCARD = newPaymentTransactionKeys("COMMCARD")
    this.DUTYAMT = newPaymentTransactionKeys("DUTYAMT")
    this.FRIEGHTAMT = newPaymentTransactionKeys("FRIEGHTAMT")
    this.ORDERDATE = newPaymentTransactionKeys("ORDERDATE")
    this.TAXEXEMPT = newPaymentTransactionKeys("TAXEXEMPT")
    this.COUNTRYCODE = newPaymentTransactionKeys("COUNTRYCODE")
    this.CUSTCODE = newPaymentTransactionKeys("CUSTCODE")
    this.CVV2 = newPaymentTransactionKeys("CVV2")
    this.ABA = newPaymentTransactionKeys("ABA")
    this.ACCTTYPE = newPaymentTransactionKeys("ACCTTYPE")
    this.DISCOUNT = newPaymentTransactionKeys("DISCOUNT")
    this.FIRSTNAME = newPaymentTransactionKeys("FIRSTNAME")
    this.LASTNAME = newPaymentTransactionKeys("LASNAME")
    this.SHIPFROMZIP = newPaymentTransactionKeys("SHIPFROMZIP")
    this.PRENOTE = newPaymentTransactionKeys("PRENOTE")
    this.CHKTYPE = newPaymentTransactionKeys("CHKTYPE")
    this.DOB = newPaymentTransactionKeys("DOB")
    this.PHONENUM = newPaymentTransactionKeys("PHONENUM")
    this.SS = newPaymentTransactionKeys("SS")
    this.COMPANYNAME = newPaymentTransactionKeys("COMPANYNAME")
    this.COUNTRY = newPaymentTransactionKeys("COUNTRY")
    this.FREIGHTAMT = newPaymentTransactionKeys("FREIGHTAMT")
    this.SHIPTOCITY = newPaymentTransactionKeys("SHIPTOCITY")
    this.SHIPTOFIRSTNAME = newPaymentTransactionKeys("SHIPTOFIRSTNAME")
    this.SHIPTOLASTNAME = newPaymentTransactionKeys("SHIPTOLASTNAME")
    this.SHIPTOSTATE = newPaymentTransactionKeys("SHIPTOSTATE")
    this.SHIPTOSTREET = newPaymentTransactionKeys("SHIPTOSTREET")
    this.SPECIAL1 = newPaymentTransactionKeys("SPECIAL1")
    this.SPECIAL2 = newPaymentTransactionKeys("SPECIAL2")
    this.SPECIAL3 = newPaymentTransactionKeys("SPECIAL3")
    this.PARTNER = newPaymentTransactionKeys("PARTNER")
    this.VENDOR = newPaymentTransactionKeys("VENDOR")
    this.USER = newPaymentTransactionKeys("USER")
    this.PWD = newPaymentTransactionKeys("PWD")
    this.CHKNUM = newPaymentTransactionKeys("CHKNUM")
    this.AVSADDR = newPaymentTransactionKeys("AVSADDR")
    this.AVSZIP = newPaymentTransactionKeys("AVSZIP")
    this.PNREF = newPaymentTransactionKeys("PNREF")
    this.RESPMSG = newPaymentTransactionKeys("RESPMSG")
    this.RESULT = newPaymentTransactionKeys("RESULT")
    this.ORIGRESULT = newPaymentTransactionKeys("ORIGRESULT")
    this.STATUS = newPaymentTransactionKeys("STATUS")
    this.FRAUDCODE = newPaymentTransactionKeys("FRAUDCODE")
    this.FRAUDMSG = newPaymentTransactionKeys("FRAUDMSG")
    this.ERRCODE = newPaymentTransactionKeys("ERRCODE")
    this.SCORE = newPaymentTransactionKeys("SCORE")
    this.REASON1 = newPaymentTransactionKeys("REASON1")
    this.REASON2 = newPaymentTransactionKeys("REASON2")
    this.REASON3 = newPaymentTransactionKeys("REASON3")
    this.EXCEPTION1 = newPaymentTransactionKeys("EXCEPTION1")
    this.EXCEPTION2 = newPaymentTransactionKeys("EXCEPTION2")
    this.EXCEPTION3 = newPaymentTransactionKeys("EXCEPTION3")
    this.EXCEPTION4 = newPaymentTransactionKeys("EXCEPTION4")
    this.EXCEPTION5 = newPaymentTransactionKeys("EXCEPTION5")
    this.EXCEPTION6 = newPaymentTransactionKeys("EXCEPTION6")
    this.EXCEPTION7 = newPaymentTransactionKeys("EXCEPTION7")
    discard

proc initPaymentTransactionKeysFactory*(this: PaymentTransactionKeysFactory) =
    this.initFieldsPaymentTransactionKeysFactory()

proc newPaymentTransactionKeysFactory*(): PaymentTransactionKeysFactory =
    result = jnewNamed(PaymentTransactionKeysFactory(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory")
    initPaymentTransactionKeysFactory(result)

proc getInstance*(t: typedesc[PaymentTransactionKeysFactory]): PaymentTransactionKeysFactory {.discardable.} =
        return PaymentTransactionKeysFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckPaymentTransactionKeysFactory() {.used.} =
        discard PaymentTransactionKeysFactory.getInstance()
        discard PaymentTransactionKeysFactory.instance


when defined(jClinits):
    proc jclinitPaymentTransactionKeysFactory*() =
        discard PaymentTransactionKeysFactory.instance


