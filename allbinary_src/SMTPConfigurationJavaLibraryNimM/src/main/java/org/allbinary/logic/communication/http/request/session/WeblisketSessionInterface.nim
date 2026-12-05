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
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule

type
    WeblisketSessionInterface* = ref object of JObject

proc newWeblisketSessionInterface*(): WeblisketSessionInterface = WeblisketSessionInterface()



method clear*(this: WeblisketSessionInterface) {.base.} =
        raise newJException("AbstractMethodError", "clear")

method getAttempts*(this: WeblisketSessionInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAttempts")

method getAuthentication*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAuthentication")

method getCreationTime*(this: WeblisketSessionInterface): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCreationTime")

method getId*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getId")

method getLastAccessedTime*(this: WeblisketSessionInterface): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastAccessedTime")

method getOrder*(this: WeblisketSessionInterface): OrderInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrder")

method getPassword*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method getPaymentMethod*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentMethod")

method getRole*(this: WeblisketSessionInterface): UserRole {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRole")

method getStoreName*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

method getTimeout*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeout")

method getUserName*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getWebAppPath*(this: WeblisketSessionInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWebAppPath")

method removeBasket*(this: WeblisketSessionInterface) {.base.} =
        raise newJException("AbstractMethodError", "removeBasket")

method setAttempts*(this: WeblisketSessionInterface, value: int32) {.base.} =
        raise newJException("AbstractMethodError", "setAttempts")

method setAuthenticated*(this: WeblisketSessionInterface) {.base.} =
        raise newJException("AbstractMethodError", "setAuthenticated")

method setAuthenticated*(this: WeblisketSessionInterface, value: bool) {.base.} =
        raise newJException("AbstractMethodError", "setAuthenticated")

method setPassword*(this: WeblisketSessionInterface, password: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

method setPaymentMethod*(this: WeblisketSessionInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPaymentMethod")

method setRole*(this: WeblisketSessionInterface, aRole: UserRole) {.base.} =
        raise newJException("AbstractMethodError", "setRole")

method setStoreName*(this: WeblisketSessionInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreName")

method setTimeout*(this: WeblisketSessionInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTimeout")

method setUserName*(this: WeblisketSessionInterface, userName: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

