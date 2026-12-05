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
# package org.allbinary.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    StoreFrontInterface* = ref object of TableMappingInterface

proc newStoreFrontInterface*(): StoreFrontInterface = StoreFrontInterface()



method isNameValid*(this: StoreFrontInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isNameValid")

method isValid*(this: StoreFrontInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")

method nameValidationInfo*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "nameValidationInfo")

method validationInfo*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "validationInfo")

method getTestHtmlPath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHtmlPath")

method getCurrentHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHostName")

method getCurrentHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHostNamePath")

method getCurrentHomeHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHomeHostName")

method getCurrentHomeHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHomeHostNamePath")

method getName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getBasketName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBasketName")

method getHomeHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHomeHostName")

method getHomeHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHomeHostNamePath")

method getHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHostName")

method getHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHostNamePath")

method getTestHomeHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHomeHostName")

method getTestHomeHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHomeHostNamePath")

method getTestHostName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHostName")

method getTestHostNamePath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHostNamePath")

method getStaticPath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStaticPath")

method getCategoryPath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCategoryPath")

method getSubStores*(this: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSubStores")

method getTagLocation*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTagLocation")

method getPackageLocation*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPackageLocation")

method getInventoryControl*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInventoryControl")

method getContextConfigurationInterface*(this: StoreFrontInterface): ContextConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getContextConfigurationInterface")

method setContextConfigurationInterface*(this: StoreFrontInterface, contextConfigurationInterface: ContextConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setContextConfigurationInterface")

method getFtp*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtp")

method getFtpPath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpPath")

method getFtpUserName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpUserName")

method getFtpPassword*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpPassword")

method getTestFtp*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtp")

method getTestFtpPath*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpPath")

method getTestFtpUserName*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpUserName")

method getTestFtpPassword*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpPassword")

method getTimeCreated*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeCreated")

method getLastModified*(this: StoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastModified")

method setName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setBasketName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setBasketName")

method setHomeHostName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setHomeHostName")

method setHomeHostNamePath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setHomeHostNamePath")

method setHostName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setHostName")

method setHostNamePath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setHostNamePath")

method setTestHomeHostName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestHomeHostName")

method setTestHomeHostNamePath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestHomeHostNamePath")

method setTestHostName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestHostName")

method setTestHostNamePath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestHostNamePath")

method setImagePath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setImagePath")

method setStaticPath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStaticPath")

method setCategoryPath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCategoryPath")

method setPackageLocation*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPackageLocation")

method setInventoryControl*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setInventoryControl")

method setFtp*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFtp")

method setFtpPath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFtpPath")

method setFtpUserName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFtpUserName")

method setFtpPassword*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFtpPassword")

method setTestFtp*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestFtp")

method setTestFtpPath*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestFtpPath")

method setTestFtpUserName*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestFtpUserName")

method setTestFtpPassword*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTestFtpPassword")

method setTimeCreated*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTimeCreated")

method setLastModified*(this: StoreFrontInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setLastModified")

method install*(this: StoreFrontInterface, current: int32, total: int32) {.base.} =
        raise newJException("AbstractMethodError", "install")

