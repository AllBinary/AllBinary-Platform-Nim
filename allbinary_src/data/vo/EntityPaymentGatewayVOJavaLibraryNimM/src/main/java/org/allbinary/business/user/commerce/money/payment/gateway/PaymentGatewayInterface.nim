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
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

type
    PaymentGatewayInterface* = ref object of TableMappingInterface

proc newPaymentGatewayInterface*(): PaymentGatewayInterface = PaymentGatewayInterface()



method getEnable*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEnable")

method getStoreName*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

method getName*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getPaymentMethod*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentMethod")

method getMode*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMode")

method getTestProtocol*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestProtocol")

method getTestServer*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestServer")

method getTestPort*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestPort")

method getTestPath*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestPath")

method getServerProtocol*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServerProtocol")

method getServer*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServer")

method getServerPort*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServerPort")

method getServerPath*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServerPath")

method getUserName*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getPassword*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method getProxyProtocol*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyProtocol")

method getProxyServer*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyServer")

method getProxyPath*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyPath")

method getProxyPort*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyPort")

method getProxyUserName*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyUserName")

method getProxyPassword*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyPassword")

method getTimeout*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeout")

method getProxyTimeout*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProxyTimeout")

method getSpecial1*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial1")

method getSpecial2*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial2")

method getSpecial3*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial3")

method getSpecial4*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial4")

method getSpecial5*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial5")

method getSpecial6*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial6")

method getSpecial7*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial7")

method getSpecial8*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial8")

method getSpecial9*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial9")

method getLastModified*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastModified")

method getTimeEntered*(this: PaymentGatewayInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeEntered")

method setEnable*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setEnable")

method setStoreName*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreName")

method setName*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setPaymentMethod*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPaymentMethod")

method setMode*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setMode")

method setTestProtocol*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestProtocol")

method setTestServer*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestServer")

method setTestPort*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestPort")

method setTestPath*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestPath")

method setServerProtocol*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServerProtocol")

method setServer*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServer")

method setServerPort*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServerPort")

method setServerPath*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServerPath")

method setUserName*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

method setPassword*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

method setProxyProtocol*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyProtocol")

method setProxyServer*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyServer")

method setProxyPath*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyPath")

method setProxyPort*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyPort")

method setProxyUserName*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyUserName")

method setProxyPassword*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyPassword")

method setTimeout*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTimeout")

method setProxyTimeout*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProxyTimeout")

method setSpecial1*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial1")

method setSpecial2*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial2")

method setSpecial3*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial3")

method setSpecial4*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial4")

method setSpecial5*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial5")

method setSpecial6*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial6")

method setSpecial7*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial7")

method setSpecial8*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial8")

method setSpecial9*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial9")

method setLastModified*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setLastModified")

method setTimeEntered*(this: PaymentGatewayInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTimeEntered")

method toHashMap*(this: PaymentGatewayInterface, isEncrypted: bool): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "toHashMap")

method toVector*(this: PaymentGatewayInterface, isEncrypted: bool): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "toVector")

