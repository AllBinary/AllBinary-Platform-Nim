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
# package org.allbinary.business.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule

type
    PaymentGateway* = ref object of PaymentGatewayInterface
        storeName*: string
        name*: string
        enable*: string
        paymentMethod*: string
        mode*: string
        testProtocol*: string
        testServer*: string
        testPort*: string
        testPath*: string
        serverProtocol*: string
        server*: string
        serverPort*: string
        serverPath*: string
        timeout*: string
        userName*: string
        password*: string
        proxyProtocol*: string
        proxyServer*: string
        proxyPort*: string
        proxyPath*: string
        proxyUserName*: string
        proxyPassword*: string
        proxyTimeout*: string
        special1*: string
        special2*: string
        special3*: string
        special4*: string
        special5*: string
        special6*: string
        special7*: string
        special8*: string
        special9*: string
        lastModified*: string
        timeEntered*: string

proc newPaymentGateway*(hashMap: HashMap): PaymentGateway
proc initPaymentGateway*(this: PaymentGateway, hashMap: HashMap)
method getFormData*(this: PaymentGateway, hashMap: HashMap) {.base.}
method getStoreName*(this: PaymentGateway): string {.discardable.}
method getName*(this: PaymentGateway): string {.discardable.}
method getEnable*(this: PaymentGateway): string {.discardable.}
method getPaymentMethod*(this: PaymentGateway): string {.discardable.}
method getMode*(this: PaymentGateway): string {.discardable.}
method getTestProtocol*(this: PaymentGateway): string {.discardable.}
method getTestServer*(this: PaymentGateway): string {.discardable.}
method getTestPort*(this: PaymentGateway): string {.discardable.}
method getTestPath*(this: PaymentGateway): string {.discardable.}
method getServerProtocol*(this: PaymentGateway): string {.discardable.}
method getServer*(this: PaymentGateway): string {.discardable.}
method getServerPort*(this: PaymentGateway): string {.discardable.}
method getServerPath*(this: PaymentGateway): string {.discardable.}
method getUserName*(this: PaymentGateway): string {.discardable.}
method getPassword*(this: PaymentGateway): string {.discardable.}
method getProxyProtocol*(this: PaymentGateway): string {.discardable.}
method getProxyServer*(this: PaymentGateway): string {.discardable.}
method getProxyPath*(this: PaymentGateway): string {.discardable.}
method getProxyPort*(this: PaymentGateway): string {.discardable.}
method getProxyUserName*(this: PaymentGateway): string {.discardable.}
method getProxyPassword*(this: PaymentGateway): string {.discardable.}
method getTimeout*(this: PaymentGateway): string {.discardable.}
method getProxyTimeout*(this: PaymentGateway): string {.discardable.}
method getSpecial1*(this: PaymentGateway): string {.discardable.}
method getSpecial2*(this: PaymentGateway): string {.discardable.}
method getSpecial3*(this: PaymentGateway): string {.discardable.}
method getSpecial4*(this: PaymentGateway): string {.discardable.}
method getSpecial5*(this: PaymentGateway): string {.discardable.}
method getSpecial6*(this: PaymentGateway): string {.discardable.}
method getSpecial7*(this: PaymentGateway): string {.discardable.}
method getSpecial8*(this: PaymentGateway): string {.discardable.}
method getSpecial9*(this: PaymentGateway): string {.discardable.}
method getLastModified*(this: PaymentGateway): string {.discardable.}
method getTimeEntered*(this: PaymentGateway): string {.discardable.}
method setEnable*(this: PaymentGateway, value: string)
method setStoreName*(this: PaymentGateway, value: string)
method setName*(this: PaymentGateway, value: string)
method setPaymentMethod*(this: PaymentGateway, value: string)
method setMode*(this: PaymentGateway, value: string)
method setTestProtocol*(this: PaymentGateway, value: string)
method setTestServer*(this: PaymentGateway, value: string)
method setTestPort*(this: PaymentGateway, value: string)
method setTestPath*(this: PaymentGateway, value: string)
method setServerProtocol*(this: PaymentGateway, value: string)
method setServer*(this: PaymentGateway, value: string)
method setServerPort*(this: PaymentGateway, value: string)
method setServerPath*(this: PaymentGateway, value: string)
method setTimeout*(this: PaymentGateway, value: string)
method setUserName*(this: PaymentGateway, value: string)
method setPassword*(this: PaymentGateway, value: string)
method setProxyProtocol*(this: PaymentGateway, value: string)
method setProxyServer*(this: PaymentGateway, value: string)
method setProxyPort*(this: PaymentGateway, value: string)
method setProxyPath*(this: PaymentGateway, value: string)
method setProxyUserName*(this: PaymentGateway, value: string)
method setProxyPassword*(this: PaymentGateway, value: string)
method setProxyTimeout*(this: PaymentGateway, value: string)
method setSpecial1*(this: PaymentGateway, value: string)
method setSpecial2*(this: PaymentGateway, value: string)
method setSpecial3*(this: PaymentGateway, value: string)
method setSpecial4*(this: PaymentGateway, value: string)
method setSpecial5*(this: PaymentGateway, value: string)
method setSpecial6*(this: PaymentGateway, value: string)
method setSpecial7*(this: PaymentGateway, value: string)
method setSpecial8*(this: PaymentGateway, value: string)
method setSpecial9*(this: PaymentGateway, value: string)
method setLastModified*(this: PaymentGateway, value: string)
method setTimeEntered*(this: PaymentGateway, value: string)
method toHashMap*(this: PaymentGateway): HashMap {.discardable.}
method toHashMap*(this: PaymentGateway, isEncrypted: bool): HashMap {.discardable.}
method toVector*(this: PaymentGateway): BasicArrayList {.discardable.}
method toVector*(this: PaymentGateway, isEncrypted: bool): BasicArrayList {.discardable.}
method getKey*(this: PaymentGateway): JObject {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayPrimaryKey as PaymentGatewayPrimaryKeyModule
export PaymentGatewayPrimaryKeyModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGateway(this: PaymentGateway) =
    this.storeName = ""
    this.name = ""
    this.enable = ""
    this.paymentMethod = ""
    this.mode = ""
    this.testProtocol = ""
    this.testServer = ""
    this.testPort = ""
    this.testPath = ""
    this.serverProtocol = ""
    this.server = ""
    this.serverPort = ""
    this.serverPath = ""
    this.timeout = ""
    this.userName = ""
    this.password = ""
    this.proxyProtocol = ""
    this.proxyServer = ""
    this.proxyPort = ""
    this.proxyPath = ""
    this.proxyUserName = ""
    this.proxyPassword = ""
    this.proxyTimeout = ""
    this.special1 = ""
    this.special2 = ""
    this.special3 = ""
    this.special4 = ""
    this.special5 = ""
    this.special6 = ""
    this.special7 = ""
    this.special8 = ""
    this.special9 = ""
    this.lastModified = ""
    this.timeEntered = ""
    discard

proc initPaymentGateway*(this: PaymentGateway, hashMap: HashMap) =
        this.initFieldsPaymentGateway()
        this.getFormData(hashMap)

proc newPaymentGateway*(hashMap: HashMap): PaymentGateway =
    result = jnewNamed(PaymentGateway(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway")
    initPaymentGateway(result, hashMap)

method getFormData*(this: PaymentGateway, hashMap: HashMap) {.base.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        let empty: string = stringUtil.EMPTY_STRING
        this.storeName = jCastString(hashMap.get(StoreFrontData.getInstance().NAME.toString()))
        this.name = jCastString(hashMap.get(PaymentGatewayData.NAME.toString()))
        this.enable = stringUtil.getNonNull(jCastString(hashMap.get(EntryData.getInstance().ENABLE.toString())))
        this.paymentMethod = stringUtil.getNonNull(jCastString(hashMap.get(PaymentData.METHOD.toString())))
        this.mode = stringUtil.getNonNull(jCastString(hashMap.get(PaymentGatewayData.MODE.toString())))
        this.testProtocol = stringUtil.getNonNull(jCastString(hashMap.get(PaymentGatewayData.TESTPROTOCOL.toString())))
        this.testServer = stringUtil.getNonNull(jCastString(hashMap.get(PaymentGatewayData.TESTSERVER.toString())))
        this.testPort = stringUtil.getNonNull(jCastString(hashMap.get(PaymentGatewayData.TESTPORT.toString())))
        this.testPath = jCastString(hashMap.get(PaymentGatewayData.TESTPATH.toString()))
        if (jIsNil(this.testPath)):
            this.testPath = empty
        this.serverProtocol = jCastString(hashMap.get(PaymentGatewayData.SERVERPROTOCOL.toString()))
        if (jIsNil(this.serverProtocol)):
            this.serverProtocol = empty
        this.server = jCastString(hashMap.get(PaymentGatewayData.SERVER.toString()))
        if (jIsNil(this.server)):
            this.server = empty
        this.serverPort = jCastString(hashMap.get(PaymentGatewayData.SERVERPORT.toString()))
        if (jIsNil(this.serverPort)):
            this.serverPort = empty
        this.serverPath = jCastString(hashMap.get(PaymentGatewayData.SERVERPATH.toString()))
        if (jIsNil(this.serverPath)):
            this.serverPath = empty
        this.userName = jCastString(hashMap.get(UserData.USERNAME.toString()))
        if (jIsNil(this.userName)):
            this.userName = empty
        this.password = jCastString(hashMap.get(UserData.PASSWORD.toString()))
        if (jIsNil(this.password)):
            this.password = empty
        this.timeout = jCastString(hashMap.get(PaymentGatewayData.TIMEOUT.toString()))
        if (jIsNil(this.timeout)):
            this.timeout = empty
        this.proxyProtocol = jCastString(hashMap.get(PaymentGatewayData.PROXYPROTOCOL.toString()))
        if (jIsNil(this.proxyProtocol)):
            this.proxyProtocol = empty
        this.proxyServer = jCastString(hashMap.get(PaymentGatewayData.PROXYSERVER.toString()))
        if (jIsNil(this.proxyServer)):
            this.proxyServer = empty
        this.proxyPort = jCastString(hashMap.get(PaymentGatewayData.PROXYPORT.toString()))
        if (jIsNil(this.proxyPort)):
            this.proxyPort = empty
        this.proxyPath = jCastString(hashMap.get(PaymentGatewayData.PROXYPATH.toString()))
        if (jIsNil(this.proxyPath)):
            this.proxyPath = empty
        this.proxyUserName = jCastString(hashMap.get(PaymentGatewayData.PROXYUSERNAME.toString()))
        if (jIsNil(this.proxyUserName)):
            this.proxyUserName = empty
        this.proxyPassword = jCastString(hashMap.get(PaymentGatewayData.PROXYPASSWORD.toString()))
        if (jIsNil(this.proxyPassword)):
            this.proxyPassword = empty
        this.proxyTimeout = jCastString(hashMap.get(PaymentGatewayData.PROXYTIMEOUT.toString()))
        if (jIsNil(this.proxyTimeout)):
            this.proxyTimeout = empty
        this.special1 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL1.toString()))
        if (jIsNil(this.special1)):
            this.special1 = empty
        this.special2 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL2.toString()))
        if (jIsNil(this.special2)):
            this.special2 = empty
        this.special3 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL3.toString()))
        if (jIsNil(this.special3)):
            this.special3 = empty
        this.special4 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL4.toString()))
        if (jIsNil(this.special4)):
            this.special4 = empty
        this.special5 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL5.toString()))
        if (jIsNil(this.special5)):
            this.special5 = empty
        this.special6 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL6.toString()))
        if (jIsNil(this.special6)):
            this.special6 = empty
        this.special7 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL7.toString()))
        if (jIsNil(this.special7)):
            this.special7 = empty
        this.special8 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL8.toString()))
        if (jIsNil(this.special8)):
            this.special8 = empty
        this.special9 = jCastString(hashMap.get(PaymentGatewayData.SPECIAL9.toString()))
        if (jIsNil(this.special9)):
            this.special9 = empty
        this.lastModified = jCastString(hashMap.get(EntryData.getInstance().LASTMODIFIED.toString()))
        if (jIsNil(this.lastModified)):
            this.lastModified = empty
        this.timeEntered = jCastString(hashMap.get(EntryData.getInstance().TIMECREATED.toString()))
        if (jIsNil(this.timeEntered)):
            this.timeEntered = empty

method getStoreName*(this: PaymentGateway): string {.discardable.} =
        return this.storeName

method getName*(this: PaymentGateway): string {.discardable.} =
        return this.name

method getEnable*(this: PaymentGateway): string {.discardable.} =
        return this.enable

method getPaymentMethod*(this: PaymentGateway): string {.discardable.} =
        return this.paymentMethod

method getMode*(this: PaymentGateway): string {.discardable.} =
        return this.mode

method getTestProtocol*(this: PaymentGateway): string {.discardable.} =
        return this.testProtocol

method getTestServer*(this: PaymentGateway): string {.discardable.} =
        return this.testServer

method getTestPort*(this: PaymentGateway): string {.discardable.} =
        return this.testPort

method getTestPath*(this: PaymentGateway): string {.discardable.} =
        return this.testPath

method getServerProtocol*(this: PaymentGateway): string {.discardable.} =
        return this.serverProtocol

method getServer*(this: PaymentGateway): string {.discardable.} =
        return this.server

method getServerPort*(this: PaymentGateway): string {.discardable.} =
        return this.serverPort

method getServerPath*(this: PaymentGateway): string {.discardable.} =
        return this.serverPath

method getUserName*(this: PaymentGateway): string {.discardable.} =
        return this.userName

method getPassword*(this: PaymentGateway): string {.discardable.} =
        return this.password

method getProxyProtocol*(this: PaymentGateway): string {.discardable.} =
        return this.proxyProtocol

method getProxyServer*(this: PaymentGateway): string {.discardable.} =
        return this.proxyServer

method getProxyPath*(this: PaymentGateway): string {.discardable.} =
        return this.proxyPath

method getProxyPort*(this: PaymentGateway): string {.discardable.} =
        return this.proxyPort

method getProxyUserName*(this: PaymentGateway): string {.discardable.} =
        return this.proxyUserName

method getProxyPassword*(this: PaymentGateway): string {.discardable.} =
        return this.proxyPassword

method getTimeout*(this: PaymentGateway): string {.discardable.} =
        return this.timeout

method getProxyTimeout*(this: PaymentGateway): string {.discardable.} =
        return this.proxyTimeout

method getSpecial1*(this: PaymentGateway): string {.discardable.} =
        return this.special1

method getSpecial2*(this: PaymentGateway): string {.discardable.} =
        return this.special2

method getSpecial3*(this: PaymentGateway): string {.discardable.} =
        return this.special3

method getSpecial4*(this: PaymentGateway): string {.discardable.} =
        return this.special4

method getSpecial5*(this: PaymentGateway): string {.discardable.} =
        return this.special5

method getSpecial6*(this: PaymentGateway): string {.discardable.} =
        return this.special6

method getSpecial7*(this: PaymentGateway): string {.discardable.} =
        return this.special7

method getSpecial8*(this: PaymentGateway): string {.discardable.} =
        return this.special8

method getSpecial9*(this: PaymentGateway): string {.discardable.} =
        return this.special9

method getLastModified*(this: PaymentGateway): string {.discardable.} =
        return this.lastModified

method getTimeEntered*(this: PaymentGateway): string {.discardable.} =
        return this.timeEntered

method setEnable*(this: PaymentGateway, value: string) =
        this.enable = value

method setStoreName*(this: PaymentGateway, value: string) =
        this.storeName = value

method setName*(this: PaymentGateway, value: string) =
        this.name = value

method setPaymentMethod*(this: PaymentGateway, value: string) =
        this.paymentMethod = value

method setMode*(this: PaymentGateway, value: string) =
        this.mode = value

method setTestProtocol*(this: PaymentGateway, value: string) =
        this.testProtocol = value

method setTestServer*(this: PaymentGateway, value: string) =
        this.testServer = value

method setTestPort*(this: PaymentGateway, value: string) =
        this.testPort = value

method setTestPath*(this: PaymentGateway, value: string) =
        this.testPath = value

method setServerProtocol*(this: PaymentGateway, value: string) =
        this.serverProtocol = value

method setServer*(this: PaymentGateway, value: string) =
        this.server = value

method setServerPort*(this: PaymentGateway, value: string) =
        this.serverPort = value

method setServerPath*(this: PaymentGateway, value: string) =
        this.serverPath = value

method setTimeout*(this: PaymentGateway, value: string) =
        this.timeout = value

method setUserName*(this: PaymentGateway, value: string) =
        this.userName = value

method setPassword*(this: PaymentGateway, value: string) =
        this.password = value

method setProxyProtocol*(this: PaymentGateway, value: string) =
        this.proxyProtocol = value

method setProxyServer*(this: PaymentGateway, value: string) =
        this.proxyServer = value

method setProxyPort*(this: PaymentGateway, value: string) =
        this.proxyPort = value

method setProxyPath*(this: PaymentGateway, value: string) =
        this.proxyPath = value

method setProxyUserName*(this: PaymentGateway, value: string) =
        this.proxyUserName = value

method setProxyPassword*(this: PaymentGateway, value: string) =
        this.proxyPassword = value

method setProxyTimeout*(this: PaymentGateway, value: string) =
        this.proxyTimeout = value

method setSpecial1*(this: PaymentGateway, value: string) =
        this.special1 = value

method setSpecial2*(this: PaymentGateway, value: string) =
        this.special2 = value

method setSpecial3*(this: PaymentGateway, value: string) =
        this.special3 = value

method setSpecial4*(this: PaymentGateway, value: string) =
        this.special4 = value

method setSpecial5*(this: PaymentGateway, value: string) =
        this.special5 = value

method setSpecial6*(this: PaymentGateway, value: string) =
        this.special6 = value

method setSpecial7*(this: PaymentGateway, value: string) =
        this.special7 = value

method setSpecial8*(this: PaymentGateway, value: string) =
        this.special8 = value

method setSpecial9*(this: PaymentGateway, value: string) =
        this.special9 = value

method setLastModified*(this: PaymentGateway, value: string) =
        this.lastModified = value

method setTimeEntered*(this: PaymentGateway, value: string) =
        this.timeEntered = value

method toHashMap*(this: PaymentGateway): HashMap {.discardable.} =
        return this.toHashMap(true)

method toHashMap*(this: PaymentGateway, isEncrypted: bool): HashMap {.discardable.} =
        var paymentGatewayHashMap: HashMap = StdUtil.getInstance().createHashMap()
        paymentGatewayHashMap.put(EntryData.getInstance().ENABLE, this.enable)
        paymentGatewayHashMap.put(StoreFrontData.getInstance().NAME.toString(), this.storeName)
        paymentGatewayHashMap.put(PaymentGatewayData.NAME.toString(), this.getName())
        paymentGatewayHashMap.put(PaymentData.METHOD.toString(), this.paymentMethod)
        paymentGatewayHashMap.put(PaymentGatewayData.MODE.toString(), this.mode)
        paymentGatewayHashMap.put(PaymentGatewayData.TESTPROTOCOL.toString(), this.testProtocol)
        paymentGatewayHashMap.put(PaymentGatewayData.TESTSERVER.toString(), this.testServer)
        paymentGatewayHashMap.put(PaymentGatewayData.TESTPORT.toString(), this.testPort)
        paymentGatewayHashMap.put(PaymentGatewayData.TESTPATH.toString(), this.testPath)
        paymentGatewayHashMap.put(PaymentGatewayData.SERVERPROTOCOL.toString(), this.serverProtocol)
        paymentGatewayHashMap.put(PaymentGatewayData.SERVER.toString(), this.server)
        paymentGatewayHashMap.put(PaymentGatewayData.SERVERPORT.toString(), this.serverPort)
        paymentGatewayHashMap.put(PaymentGatewayData.SERVERPATH.toString(), this.serverPath)
        if isEncrypted:
            var superCrypt: SuperCrypt = newSuperCrypt(PaymentGatewayData.CRYPTNUM)
            paymentGatewayHashMap.put(UserData.USERNAME.toString(), superCrypt.encrypt(this.userName))
            paymentGatewayHashMap.put(UserData.PASSWORD.toString(), superCrypt.encrypt(this.password))
            discard
        else:
            paymentGatewayHashMap.put(UserData.USERNAME.toString(), this.userName)
            paymentGatewayHashMap.put(UserData.PASSWORD.toString(), this.password)
        paymentGatewayHashMap.put(PaymentGatewayData.TIMEOUT.toString(), this.timeout)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYPROTOCOL.toString(), this.proxyProtocol)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYSERVER.toString(), this.proxyServer)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYPORT.toString(), this.proxyPort)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYPATH.toString(), this.proxyPath)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYUSERNAME.toString(), this.proxyUserName)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYPASSWORD.toString(), this.proxyPassword)
        paymentGatewayHashMap.put(PaymentGatewayData.PROXYTIMEOUT.toString(), this.proxyTimeout)
        if isEncrypted:
            var superCrypt: SuperCrypt = newSuperCrypt(PaymentGatewayData.CRYPTNUM)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL1.toString(), superCrypt.encrypt(this.special1))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL2.toString(), superCrypt.encrypt(this.special2))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL3.toString(), superCrypt.encrypt(this.special3))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL4.toString(), superCrypt.encrypt(this.special4))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL5.toString(), superCrypt.encrypt(this.special5))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL6.toString(), superCrypt.encrypt(this.special6))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL7.toString(), superCrypt.encrypt(this.special7))
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL8.toString(), superCrypt.encrypt(this.special8))
            discard
        else:
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL1.toString(), this.special1)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL2.toString(), this.special2)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL3.toString(), this.special3)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL4.toString(), this.special4)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL5.toString(), this.special5)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL6.toString(), this.special6)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL7.toString(), this.special7)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL8.toString(), this.special8)
            paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL9.toString(), this.special9)
        paymentGatewayHashMap.put(EntryData.getInstance().LASTMODIFIED.toString(), this.lastModified)
        return paymentGatewayHashMap

method toVector*(this: PaymentGateway): BasicArrayList {.discardable.} =
        return this.toVector(true)

method toVector*(this: PaymentGateway, isEncrypted: bool): BasicArrayList {.discardable.} =
        var updateVector: BasicArrayList = newBasicArrayListD()
        updateVector.add(this.enable)
        updateVector.add(this.storeName)
        updateVector.add(this.getName())
        updateVector.add(this.paymentMethod)
        updateVector.add(this.mode)
        updateVector.add(this.testProtocol)
        updateVector.add(this.testServer)
        updateVector.add(this.testPort)
        updateVector.add(this.testPath)
        updateVector.add(this.serverProtocol)
        updateVector.add(this.server)
        updateVector.add(this.serverPort)
        updateVector.add(this.serverPath)
        if isEncrypted:
            var superCrypt: SuperCrypt = newSuperCrypt(PaymentGatewayData.CRYPTNUM)
            updateVector.add(superCrypt.encrypt(this.userName))
            updateVector.add(superCrypt.encrypt(this.password))
            discard
        else:
            updateVector.add(this.userName)
            updateVector.add(this.password)
        updateVector.add(this.timeout)
        updateVector.add(this.proxyProtocol)
        updateVector.add(this.proxyServer)
        updateVector.add(this.proxyPort)
        updateVector.add(this.proxyPath)
        updateVector.add(this.proxyUserName)
        updateVector.add(this.proxyPassword)
        updateVector.add(this.proxyTimeout)
        if isEncrypted:
            var superCrypt: SuperCrypt = newSuperCrypt(PaymentGatewayData.CRYPTNUM)
            updateVector.add(superCrypt.encrypt(this.special1))
            updateVector.add(superCrypt.encrypt(this.special2))
            updateVector.add(superCrypt.encrypt(this.special3))
            updateVector.add(superCrypt.encrypt(this.special4))
            updateVector.add(superCrypt.encrypt(this.special5))
            updateVector.add(superCrypt.encrypt(this.special6))
            updateVector.add(superCrypt.encrypt(this.special7))
            updateVector.add(superCrypt.encrypt(this.special8))
            updateVector.add(superCrypt.encrypt(this.special9))
            discard
        else:
            updateVector.add(this.special1)
            updateVector.add(this.special2)
            updateVector.add(this.special3)
            updateVector.add(this.special4)
            updateVector.add(this.special5)
            updateVector.add(this.special6)
            updateVector.add(this.special7)
            updateVector.add(this.special8)
            updateVector.add(this.special9)
        return updateVector

method getKey*(this: PaymentGateway): JObject {.discardable.} =
        return JObject(JObject(newPaymentGatewayPrimaryKey(this.getStoreName(), this.getName())))

