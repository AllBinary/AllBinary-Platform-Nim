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
# package org.allbinary.logic.communication.http.request.session

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    WeblisketSession* = ref object of WeblisketSessionInterface
        session*: HttpSession

proc newWeblisketSession*(hashMap: HashMap, pageContext: PageContext): WeblisketSession
proc newWeblisketSession*(hashMap: HashMap, httpServletRequest: HttpServletRequest): WeblisketSession
proc initWeblisketSession*(this: WeblisketSession, hashMap: HashMap, pageContext: PageContext)
proc initWeblisketSession*(this: WeblisketSession, hashMap: HashMap, httpServletRequest: HttpServletRequest)
method getId*(this: WeblisketSession): string {.discardable.}
method setPassword*(this: WeblisketSession, password: string)
method setUserName*(this: WeblisketSession, userName: string)
method setPaymentMethod*(this: WeblisketSession, value: string)
method setAuthenticated*(this: WeblisketSession)
method setRole*(this: WeblisketSession, aRole: UserRole)
method setAttempts*(this: WeblisketSession, value: int32)
method setTimeout*(this: WeblisketSession, value: string)
method setStoreName*(this: WeblisketSession, value: string)
method getWebAppPath*(this: WeblisketSession): string {.discardable.}
method getUserName*(this: WeblisketSession): string {.discardable.}
method getPassword*(this: WeblisketSession): string {.discardable.}
method getPaymentMethod*(this: WeblisketSession): string {.discardable.}
method getAuthentication*(this: WeblisketSession): string {.discardable.}
method getAttempts*(this: WeblisketSession): int32 {.discardable.}
method getTimeout*(this: WeblisketSession): string {.discardable.}
method getStoreName*(this: WeblisketSession): string {.discardable.}
method getRole*(this: WeblisketSession): UserRole {.discardable.}
method getOrder*(this: WeblisketSession): OrderInterface {.discardable.}
method setAuthenticated*(this: WeblisketSession, value: bool)
method clear*(this: WeblisketSession)
method getCreationTime*(this: WeblisketSession): int64 {.discardable.}
method getLastAccessedTime*(this: WeblisketSession): int64 {.discardable.}
method removeBasket*(this: WeblisketSession)

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/inventory/basket/Basket as BasketModule
export BasketModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/role/UserRoleB as UserRoleBModule
export UserRoleBModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule


# Java field initializers run after the base initializer
proc initFieldsWeblisketSession(this: WeblisketSession) =
    
    discard

proc initWeblisketSession*(this: WeblisketSession, hashMap: HashMap, pageContext: PageContext) =
        initWeblisketSession(this, hashMap, HttpServletRequest(JObject(pageContext.getRequest())))

proc newWeblisketSession*(hashMap: HashMap, pageContext: PageContext): WeblisketSession =
    result = jnewNamed(WeblisketSession(), "org.allbinary.logic.communication.http.request.session.WeblisketSession")
    initWeblisketSession(result, hashMap, pageContext)

proc initWeblisketSession*(this: WeblisketSession, hashMap: HashMap, httpServletRequest: HttpServletRequest) =
        this.initFieldsWeblisketSession()
        var propertiesHashMap: HashMap = hashMap
        var request: HttpServletRequest = httpServletRequest
        this.session = request.getSession(true)
        if (jIsNil(this.getStoreName())):
            this.setStoreName(jCastString(propertiesHashMap.get(StoreFrontData.getInstance().NAME)))

proc newWeblisketSession*(hashMap: HashMap, httpServletRequest: HttpServletRequest): WeblisketSession =
    result = jnewNamed(WeblisketSession(), "org.allbinary.logic.communication.http.request.session.WeblisketSession")
    initWeblisketSession(result, hashMap, httpServletRequest)

method getId*(this: WeblisketSession): string {.discardable.} =
        return this.session.getId()

method setPassword*(this: WeblisketSession, password: string) =
        this.session.setAttribute(UserData.PASSWORD, password)

method setUserName*(this: WeblisketSession, userName: string) =
        this.session.setAttribute(UserData.USERNAME, userName)

method setPaymentMethod*(this: WeblisketSession, value: string) =
        this.session.setAttribute(PaymentGatewayData.NAME.toString(), value)

method setAuthenticated*(this: WeblisketSession) =
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING)

method setRole*(this: WeblisketSession, aRole: UserRole) =
        this.session.setAttribute(UserRoleData.NAME.toString(), aRole)

method setAttempts*(this: WeblisketSession, value: int32) =
        this.session.setAttribute(WeblisketSessionData.ATTEMPTS, value)

method setTimeout*(this: WeblisketSession, value: string) =
        this.session.setAttribute(WeblisketSessionData.TIMEOUT, value)

method setStoreName*(this: WeblisketSession, value: string) =
        this.session.setAttribute(StoreFrontData.getInstance().NAME, value)

method getWebAppPath*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(GLOBALS2.WEBAPPPATH))

method getUserName*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(UserData.USERNAME))

method getPassword*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(UserData.PASSWORD))

method getPaymentMethod*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(PaymentGatewayData.NAME.toString()))

method getAuthentication*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(WeblisketSessionData.AUTHENTICATED))

method getAttempts*(this: WeblisketSession): int32 {.discardable.} =
        return jUnboxInteger(this.session.getAttribute(WeblisketSessionData.ATTEMPTS))

method getTimeout*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(WeblisketSessionData.TIMEOUT))

method getStoreName*(this: WeblisketSession): string {.discardable.} =
        return jCastString(this.session.getAttribute(StoreFrontData.getInstance().NAME))

method getRole*(this: WeblisketSession): UserRole {.discardable.} =
        var userRole: UserRole = UserRole(JObject(this.session.getAttribute(UserRoleData.NAME.toString())))
        if (not jIsNil(userRole)):
            return UserRoleB.getRole(userRole.getBasicUserRole().getRole())
        else:
            return nil

method getOrder*(this: WeblisketSession): OrderInterface {.discardable.} =
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getStoreName())
        var basketName: string = storeFrontInterface.getBasketName()
        if (not StringValidationUtil.getInstance().isEmpty(basketName)):
            var orderInterface: OrderInterface = OrderInterface(JObject(this.session.getAttribute(basketName)))
            if (jIsNil(orderInterface)):
                orderInterface = OrderInterface(JObject(newOrder(newBasket())))
            this.session.setAttribute(basketName, orderInterface)
            return orderInterface
        else:
            raise newJException("Exception", "Basket Name Not Found")

method setAuthenticated*(this: WeblisketSession, value: bool) =
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING)

method clear*(this: WeblisketSession) =
        this.session.removeAttribute(WeblisketSessionData.AUTHENTICATED)
        this.session.removeAttribute(WeblisketSessionData.TIMEOUT)
        this.session.removeAttribute(UserRoleData.NAME.toString())
        this.session.removeAttribute(UserData.USERNAME)

method getCreationTime*(this: WeblisketSession): int64 {.discardable.} =
        return this.session.getCreationTime()

method getLastAccessedTime*(this: WeblisketSession): int64 {.discardable.} =
        return this.session.getLastAccessedTime()

method removeBasket*(this: WeblisketSession) =
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getStoreName())
        var basketName: string = storeFrontInterface.getBasketName()
        if (not StringValidationUtil.getInstance().isEmpty(basketName)):
            this.session.removeAttribute(basketName)

