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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResultInterface as TransactionResultInterfaceModule
export TransactionResultInterfaceModule

type
    TransactionResult* = ref object of TransactionResultInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        keyValuePairs*: HashMap
        jresult*: string

proc newTransactionResult*(jresult: string): TransactionResult
proc newTransactionResult*(keyValuePairs: HashMap): TransactionResult
proc initTransactionResult*(this: TransactionResult, jresult: string)
proc initTransactionResult*(this: TransactionResult, keyValuePairs: HashMap)
method toString*(this: TransactionResult): string {.discardable.}
method toHashMap*(this: TransactionResult): HashMap {.base, discardable.}
method getAllPossibleKeys*(this: TransactionResult): BasicArrayList {.base, discardable.}
method getValues*(this: TransactionResult): BasicArrayList {.discardable.}
method getPnRef*(this: TransactionResult): string {.discardable.}
method getRespMsg*(this: TransactionResult): string {.discardable.}
method getResult*(this: TransactionResult): string {.discardable.}
method getScore*(this: TransactionResult): string {.discardable.}
method getStatus*(this: TransactionResult): string {.discardable.}
method getFraudCode*(this: TransactionResult): string {.discardable.}
method getFraudMsg*(this: TransactionResult): string {.discardable.}
method getOrigResult*(this: TransactionResult): string {.discardable.}
method getAvsAddr*(this: TransactionResult): string {.discardable.}
method getAvsZip*(this: TransactionResult): string {.discardable.}
method getErrCode*(this: TransactionResult): string {.discardable.}
method getException1*(this: TransactionResult): string {.discardable.}
method getException2*(this: TransactionResult): string {.discardable.}
method getException3*(this: TransactionResult): string {.discardable.}
method getException4*(this: TransactionResult): string {.discardable.}
method getException5*(this: TransactionResult): string {.discardable.}
method getException6*(this: TransactionResult): string {.discardable.}
method getException7*(this: TransactionResult): string {.discardable.}
method getReason1*(this: TransactionResult): string {.discardable.}
method getReason2*(this: TransactionResult): string {.discardable.}
method getReason3*(this: TransactionResult): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionKeysFactory as PaymentTransactionKeysFactoryModule
export PaymentTransactionKeysFactoryModule


# Java field initializers run after the base initializer
proc initFieldsTransactionResult(this: TransactionResult) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initTransactionResult*(this: TransactionResult, jresult: string) =
        this.initFieldsTransactionResult()
        try:
            this.jresult = jresult
            var tokenizer: Tokenizer = newTokenizer(CommonSeps.getInstance().AMPERSAND)
            var tokens: BasicArrayList = tokenizer.getTokensFromString(jresult, newBasicArrayListD())
            var tokenizer2: Tokenizer = newTokenizer(CommonSeps.getInstance().EQUALS)
            var hashtable: ABHashtable = tokenizer2.getTokens(tokens)
            this.keyValuePairs.putAll(hashtable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var exceptionMessage: string = "TransactionResult Constructor Failed"
            this.logUtil.putF(exceptionMessage, this, this.commonStrings.CONSTRUCTOR)

proc newTransactionResult*(jresult: string): TransactionResult =
    result = jnewNamed(TransactionResult(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult")
    initTransactionResult(result, jresult)

proc initTransactionResult*(this: TransactionResult, keyValuePairs: HashMap) =
        var keyValuePairs = keyValuePairs
        this.initFieldsTransactionResult()
        keyValuePairs = keyValuePairs
        this.jresult = "Needs to have the hashmap converted to string for other constructor"

proc newTransactionResult*(keyValuePairs: HashMap): TransactionResult =
    result = jnewNamed(TransactionResult(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult")
    initTransactionResult(result, keyValuePairs)

method toString*(this: TransactionResult): string {.discardable.} =
        return this.jresult

method toHashMap*(this: TransactionResult): HashMap {.base, discardable.} =
        return this.keyValuePairs

method getAllPossibleKeys*(this: TransactionResult): BasicArrayList {.base, discardable.} =
        var paymentTransactionKeysFactory: PaymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance()
        var verisignResponseKeys: BasicArrayList = newBasicArrayListD()
        verisignResponseKeys.add(paymentTransactionKeysFactory.RESULT.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.PNREF.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.RESPMSG.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.AUTHCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.AVSADDR.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.AVSZIP.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.ORIGRESULT.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.STATUS.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.FRAUDCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.FRAUDMSG.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.ERRCODE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.SCORE.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON1.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON2.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON3.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION1.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION2.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION3.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION4.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION5.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION6.toString())
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION7.toString())
        return verisignResponseKeys

method getValues*(this: TransactionResult): BasicArrayList {.discardable.} =
        var keyVector: BasicArrayList = this.getAllPossibleKeys()
        var valueVector: BasicArrayList = newBasicArrayListD()
        var size: int32 = keyVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var key: string = jCastString(keyVector.get(i))
                if this.keyValuePairs.containsKey(key):
                    valueVector.add(this.keyValuePairs.get(key))
                    discard
                else:
                    let stringUtil: StringUtil = StringUtil.getInstance()
                    valueVector.add(stringUtil.EMPTY_STRING)
        return valueVector

method getPnRef*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().PNREF.toString()))

method getRespMsg*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().RESPMSG.toString()))

method getResult*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().RESULT.toString()))

method getScore*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().SCORE.toString()))

method getStatus*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().STATUS.toString()))

method getFraudCode*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().FRAUDCODE.toString()))

method getFraudMsg*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().FRAUDMSG.toString()))

method getOrigResult*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().ORIGRESULT.toString()))

method getAvsAddr*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().AVSADDR.toString()))

method getAvsZip*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().AVSZIP.toString()))

method getErrCode*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().ERRCODE.toString()))

method getException1*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION1.toString()))

method getException2*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION2.toString()))

method getException3*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION3.toString()))

method getException4*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION4.toString()))

method getException5*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION5.toString()))

method getException6*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION6.toString()))

method getException7*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().EXCEPTION7.toString()))

method getReason1*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().REASON1.toString()))

method getReason2*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().REASON2.toString()))

method getReason3*(this: TransactionResult): string {.discardable.} =
        return jCastString(this.keyValuePairs.get(PaymentTransactionKeysFactory.getInstance().REASON3.toString()))

