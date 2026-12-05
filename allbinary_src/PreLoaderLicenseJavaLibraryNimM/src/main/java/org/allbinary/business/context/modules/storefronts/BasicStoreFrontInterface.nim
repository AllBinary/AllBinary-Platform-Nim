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
# package org.allbinary.business.context.modules.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicStoreFrontInterface* = ref object of JObject

proc newBasicStoreFrontInterface*(): BasicStoreFrontInterface = BasicStoreFrontInterface()



method getTestHtmlPath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHtmlPath")

method getCurrentHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHostName")

method getCurrentHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHostNamePath")

method getCurrentHomeHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHomeHostName")

method getCurrentHomeHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentHomeHostNamePath")

method getName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getUserName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getBasketName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBasketName")

method getHomeHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHomeHostName")

method getHomeHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHomeHostNamePath")

method getHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHostName")

method getHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHostNamePath")

method getTestHomeHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHomeHostName")

method getTestHomeHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHomeHostNamePath")

method getTestHostName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHostName")

method getTestHostNamePath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestHostNamePath")

method getStaticPath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStaticPath")

method getCategoryPath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCategoryPath")

method getSubStores*(this: BasicStoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSubStores")

method getTagLocation*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTagLocation")

method getPackageLocation*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPackageLocation")

method getInventoryControl*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInventoryControl")

method getFtp*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtp")

method getFtpPath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpPath")

method getFtpUserName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpUserName")

method getFtpPassword*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFtpPassword")

method getTestFtp*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtp")

method getTestFtpPath*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpPath")

method getTestFtpUserName*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpUserName")

method getTestFtpPassword*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTestFtpPassword")

method getTimeCreated*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeCreated")

method getLastModified*(this: BasicStoreFrontInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastModified")

