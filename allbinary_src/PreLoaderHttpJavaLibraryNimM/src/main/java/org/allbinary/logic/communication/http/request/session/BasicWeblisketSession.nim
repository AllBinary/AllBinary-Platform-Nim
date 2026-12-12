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
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule

type
    BasicWeblisketSession* = ref object of JObject
        session*: HttpSession
        pageContext*: PageContext

proc newBasicWeblisketSession*(pageContext: PageContext): BasicWeblisketSession
proc initBasicWeblisketSession*(this: BasicWeblisketSession, pageContext: PageContext)
method setRole*(this: BasicWeblisketSession, aRole: BasicUserRole) {.base.}
method getRole*(this: BasicWeblisketSession): BasicUserRole {.base, discardable.}
method setPassword*(this: BasicWeblisketSession, password: string) {.base.}
method setUserName*(this: BasicWeblisketSession, userName: string) {.base.}
method setPaymentMethod*(this: BasicWeblisketSession, value: string) {.base.}
method setAuthenticated*(this: BasicWeblisketSession) {.base.}
method setAttempts*(this: BasicWeblisketSession, value: int32) {.base.}
method setTimeout*(this: BasicWeblisketSession, value: string) {.base.}
method setStoreName*(this: BasicWeblisketSession, value: string) {.base.}
method getWebAppPath*(this: BasicWeblisketSession): string {.base, discardable.}
method getUserName*(this: BasicWeblisketSession): string {.base, discardable.}
method getPassword*(this: BasicWeblisketSession): string {.base, discardable.}
method getPaymentMethod*(this: BasicWeblisketSession): string {.base, discardable.}
method getAuthentication*(this: BasicWeblisketSession): string {.base, discardable.}
method getAttempts*(this: BasicWeblisketSession): int32 {.base, discardable.}
method getTimeout*(this: BasicWeblisketSession): string {.base, discardable.}
method getStoreName*(this: BasicWeblisketSession): string {.base, discardable.}
method setAuthenticated*(this: BasicWeblisketSession, value: bool) {.base.}
method clear*(this: BasicWeblisketSession) {.base.}
method getCreationTime*(this: BasicWeblisketSession): int64 {.base, discardable.}
method getLastAccessedTime*(this: BasicWeblisketSession): int64 {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/role/BasicUserRoleData as BasicUserRoleDataModule
export BasicUserRoleDataModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule


# Java field initializers run after the base initializer
proc initFieldsBasicWeblisketSession(this: BasicWeblisketSession) =
    
    
    discard

proc initBasicWeblisketSession*(this: BasicWeblisketSession, pageContext: PageContext) =
        this.initFieldsBasicWeblisketSession()
        this.pageContext = pageContext
        var request: HttpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
        this.session = request.getSession(true)

proc newBasicWeblisketSession*(pageContext: PageContext): BasicWeblisketSession =
    result = jnewNamed(BasicWeblisketSession(), "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession")
    initBasicWeblisketSession(result, pageContext)

method setRole*(this: BasicWeblisketSession, aRole: BasicUserRole) {.base.} =
        this.session.setAttribute(BasicUserRoleData.NAME.toString(), aRole)

method getRole*(this: BasicWeblisketSession): BasicUserRole {.base, discardable.} =
        return BasicUserRole(JObject(this.session.getAttribute(BasicUserRoleData.NAME.toString())))

method setPassword*(this: BasicWeblisketSession, password: string) {.base.} =
        this.session.setAttribute(UserData.PASSWORD, password)

method setUserName*(this: BasicWeblisketSession, userName: string) {.base.} =
        this.session.setAttribute(UserData.USERNAME, userName)

method setPaymentMethod*(this: BasicWeblisketSession, value: string) {.base.} =
        this.session.setAttribute(PaymentGatewayData.NAME.toString(), value)

method setAuthenticated*(this: BasicWeblisketSession) {.base.} =
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().TRUE_STRING)

method setAttempts*(this: BasicWeblisketSession, value: int32) {.base.} =
        this.session.setAttribute(WeblisketSessionData.ATTEMPTS, value)

method setTimeout*(this: BasicWeblisketSession, value: string) {.base.} =
        this.session.setAttribute(WeblisketSessionData.TIMEOUT, value)

method setStoreName*(this: BasicWeblisketSession, value: string) {.base.} =
        this.session.setAttribute(StoreFrontData.getInstance().NAME, value)

method getWebAppPath*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(GLOBALS2.WEBAPPPATH))

method getUserName*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(UserData.USERNAME))

method getPassword*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(UserData.PASSWORD))

method getPaymentMethod*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(PaymentGatewayData.NAME.toString()))

method getAuthentication*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(WeblisketSessionData.AUTHENTICATED))

method getAttempts*(this: BasicWeblisketSession): int32 {.base, discardable.} =
        return jUnboxInteger(this.session.getAttribute(WeblisketSessionData.ATTEMPTS))

method getTimeout*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(WeblisketSessionData.TIMEOUT))

method getStoreName*(this: BasicWeblisketSession): string {.base, discardable.} =
        return jCastString(this.session.getAttribute(StoreFrontData.getInstance().NAME))

method setAuthenticated*(this: BasicWeblisketSession, value: bool) {.base.} =
        this.session.setAttribute(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance().FALSE_STRING)

method clear*(this: BasicWeblisketSession) {.base.} =
        this.session.removeAttribute(WeblisketSessionData.AUTHENTICATED)
        this.session.removeAttribute(WeblisketSessionData.TIMEOUT)
        this.session.removeAttribute(BasicUserRoleData.NAME.toString())
        this.session.removeAttribute(UserData.USERNAME)

method getCreationTime*(this: BasicWeblisketSession): int64 {.base, discardable.} =
        return this.session.getCreationTime()

method getLastAccessedTime*(this: BasicWeblisketSession): int64 {.base, discardable.} =
        var lastAccessedTime: int64 = this.session.getLastAccessedTime()
        return lastAccessedTime

