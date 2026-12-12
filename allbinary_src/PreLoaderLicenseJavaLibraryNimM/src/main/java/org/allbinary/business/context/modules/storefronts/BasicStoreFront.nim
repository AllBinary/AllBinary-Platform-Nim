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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefronts/BasicStoreFrontInterface as BasicStoreFrontInterfaceModule
export BasicStoreFrontInterfaceModule

type
    BasicStoreFront* = ref object of BasicStoreFrontInterface
        name*: string
        userName*: string
        basketName*: string
        homeHostName*: string
        homeHostNamePath*: string
        hostName*: string
        hostNamePath*: string
        testHomeHostName*: string
        testHomeHostNamePath*: string
        testHostName*: string
        testHostNamePath*: string
        imagePath*: string
        staticPath*: string
        categoryPath*: string
        inventoryControl*: string
        subStores*: string
        tagLocation*: string
        packageLocation*: string
        ftp*: string
        ftpPath*: string
        ftpUserName*: string
        ftpPassword*: string
        testFtp*: string
        testFtpPath*: string
        testFtpUserName*: string
        testFtpPassword*: string
        timeCreated*: string
        lastModified*: string

proc newBasicStoreFront*(): BasicStoreFront
proc newBasicStoreFront*(storeHashMap: HashMap): BasicStoreFront
proc initBasicStoreFront*(this: BasicStoreFront)
proc initBasicStoreFront*(this: BasicStoreFront, storeHashMap: HashMap)
method getTestHtmlPath*(this: BasicStoreFront): string {.discardable.}
method getCurrentHostName*(this: BasicStoreFront): string {.discardable.}
method getCurrentHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getCurrentHomeHostName*(this: BasicStoreFront): string {.discardable.}
method getCurrentHomeHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getName*(this: BasicStoreFront): string {.discardable.}
method getUserName*(this: BasicStoreFront): string {.discardable.}
method getBasketName*(this: BasicStoreFront): string {.discardable.}
method getHomeHostName*(this: BasicStoreFront): string {.discardable.}
method getHomeHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getHostName*(this: BasicStoreFront): string {.discardable.}
method getHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getTestHomeHostName*(this: BasicStoreFront): string {.discardable.}
method getTestHomeHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getTestHostName*(this: BasicStoreFront): string {.discardable.}
method getTestHostNamePath*(this: BasicStoreFront): string {.discardable.}
method getStaticPath*(this: BasicStoreFront): string {.discardable.}
method getCategoryPath*(this: BasicStoreFront): string {.discardable.}
method getInventoryControl*(this: BasicStoreFront): string {.discardable.}
method getSubStores*(this: BasicStoreFront): BasicArrayList {.discardable.}
method getTagLocation*(this: BasicStoreFront): string {.discardable.}
method getPackageLocation*(this: BasicStoreFront): string {.discardable.}
method getFtp*(this: BasicStoreFront): string {.discardable.}
method getFtpUserName*(this: BasicStoreFront): string {.discardable.}
method getFtpPassword*(this: BasicStoreFront): string {.discardable.}
method getTestFtp*(this: BasicStoreFront): string {.discardable.}
method getTestFtpUserName*(this: BasicStoreFront): string {.discardable.}
method getTestFtpPassword*(this: BasicStoreFront): string {.discardable.}
method getFtpPath*(this: BasicStoreFront): string {.discardable.}
method getTestFtpPath*(this: BasicStoreFront): string {.discardable.}
method getTimeCreated*(this: BasicStoreFront): string {.discardable.}
method getLastModified*(this: BasicStoreFront): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule


# Java field initializers run after the base initializer
proc initFieldsBasicStoreFront(this: BasicStoreFront) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initBasicStoreFront*(this: BasicStoreFront) =
        this.initFieldsBasicStoreFront()
        discard

proc newBasicStoreFront*(): BasicStoreFront =
    result = jnewNamed(BasicStoreFront(), "org.allbinary.business.context.modules.storefronts.BasicStoreFront")
    initBasicStoreFront(result)

proc initBasicStoreFront*(this: BasicStoreFront, storeHashMap: HashMap) =
        this.initFieldsBasicStoreFront()
        var storeFrontData: StoreFrontData = StoreFrontData.getInstance()
        this.name = jCastString(storeHashMap.get(storeFrontData.NAME))
        this.userName = jCastString(storeHashMap.get(UserData.USERNAME))
        this.basketName = jCastString(storeHashMap.get(storeFrontData.NAME))
        this.homeHostName = jCastString(storeHashMap.get(storeFrontData.HOMEHOSTNAME))
        this.homeHostNamePath = jCastString(storeHashMap.get(storeFrontData.HOMEHOSTNAMEPATH))
        this.hostName = jCastString(storeHashMap.get(storeFrontData.HOSTNAME))
        this.hostNamePath = jCastString(storeHashMap.get(storeFrontData.HOSTNAMEPATH))
        this.testHomeHostName = jCastString(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAME))
        this.testHomeHostNamePath = jCastString(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAMEPATH))
        this.testHostName = jCastString(storeHashMap.get(storeFrontData.TESTHOSTNAME))
        this.testHostNamePath = jCastString(storeHashMap.get(storeFrontData.TESTHOSTNAMEPATH))
        this.imagePath = jCastString(storeHashMap.get(storeFrontData.IMAGEPATH))
        this.staticPath = jCastString(storeHashMap.get(storeFrontData.STATICPATH))
        this.categoryPath = jCastString(storeHashMap.get(storeFrontData.CATEGORYPATH))
        this.inventoryControl = jCastString(storeHashMap.get(storeFrontData.INVENTORYCONTROL))
        this.subStores = jCastString(storeHashMap.get(storeFrontData.SUBSTORES))
        this.tagLocation = jCastString(storeHashMap.get(storeFrontData.TAGLOCATION))
        this.packageLocation = jCastString(storeHashMap.get(storeFrontData.PACKAGELOCATION))
        this.ftp = jCastString(storeHashMap.get(storeFrontData.FTP))
        this.ftpPath = jCastString(storeHashMap.get(storeFrontData.FTPPATH))
        this.ftpUserName = jCastString(storeHashMap.get(storeFrontData.FTPUSERNAME))
        this.ftpPassword = jCastString(storeHashMap.get(storeFrontData.FTPPASSWORD))
        this.testFtp = jCastString(storeHashMap.get(storeFrontData.TESTFTP))
        this.testFtpPath = jCastString(storeHashMap.get(storeFrontData.TESTFTPPATH))
        this.testFtpUserName = jCastString(storeHashMap.get(storeFrontData.TESTFTPUSERNAME))
        this.testFtpPassword = jCastString(storeHashMap.get(storeFrontData.TESTFTPPASSWORD))
        this.timeCreated = jCastString(storeHashMap.get(EntryData.getInstance().TIMECREATED))
        this.lastModified = jCastString(storeHashMap.get(EntryData.getInstance().LASTMODIFIED))

proc newBasicStoreFront*(storeHashMap: HashMap): BasicStoreFront =
    result = jnewNamed(BasicStoreFront(), "org.allbinary.business.context.modules.storefronts.BasicStoreFront")
    initBasicStoreFront(result, storeHashMap)

method getTestHtmlPath*(this: BasicStoreFront): string {.discardable.} =
        return jstr(URLGLOBALS.getTestHtmlPath()) & jstr(this.getCurrentHostNamePath())

method getCurrentHostName*(this: BasicStoreFront): string {.discardable.} =
        var location: string = ""
        if URLGLOBALS.isTestingMode():
            location = this.getTestHostName()
            discard
        else:
            location = this.getHostName()
        return location

method getCurrentHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        var location: string = ""
        if URLGLOBALS.isTestingMode():
            location = this.getTestHostNamePath()
            discard
        else:
            location = this.getHostNamePath()
        return location

method getCurrentHomeHostName*(this: BasicStoreFront): string {.discardable.} =
        var location: string = ""
        if URLGLOBALS.isTestingMode():
            location = this.getTestHomeHostName()
            discard
        else:
            location = this.getHomeHostName()
        return location

method getCurrentHomeHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        var location: string = ""
        if URLGLOBALS.isTestingMode():
            location = this.getTestHomeHostNamePath()
            discard
        else:
            location = this.getHomeHostNamePath()
        return location

method getName*(this: BasicStoreFront): string {.discardable.} =
        return this.name

method getUserName*(this: BasicStoreFront): string {.discardable.} =
        return this.userName

method getBasketName*(this: BasicStoreFront): string {.discardable.} =
        return this.basketName

method getHomeHostName*(this: BasicStoreFront): string {.discardable.} =
        return this.homeHostName

method getHomeHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        return this.homeHostNamePath

method getHostName*(this: BasicStoreFront): string {.discardable.} =
        return this.hostName

method getHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        return this.hostNamePath

method getTestHomeHostName*(this: BasicStoreFront): string {.discardable.} =
        return this.testHomeHostName

method getTestHomeHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        return this.testHomeHostNamePath

method getTestHostName*(this: BasicStoreFront): string {.discardable.} =
        return this.testHostName

method getTestHostNamePath*(this: BasicStoreFront): string {.discardable.} =
        return this.testHostNamePath

method getStaticPath*(this: BasicStoreFront): string {.discardable.} =
        return this.staticPath

method getCategoryPath*(this: BasicStoreFront): string {.discardable.} =
        return this.categoryPath

method getInventoryControl*(this: BasicStoreFront): string {.discardable.} =
        return this.inventoryControl

method getSubStores*(this: BasicStoreFront): BasicArrayList {.discardable.} =
        try:
            var tokenizer: Tokenizer = newTokenizer(CommonSeps.getInstance().SEMICOLON)
            var subStoreVector: BasicArrayList = tokenizer.getTokensFromString(this.subStores, newBasicArrayListD())
            return subStoreVector
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method getTagLocation*(this: BasicStoreFront): string {.discardable.} =
        return this.tagLocation

method getPackageLocation*(this: BasicStoreFront): string {.discardable.} =
        return this.packageLocation

method getFtp*(this: BasicStoreFront): string {.discardable.} =
        return this.ftp

method getFtpUserName*(this: BasicStoreFront): string {.discardable.} =
        return this.ftpUserName

method getFtpPassword*(this: BasicStoreFront): string {.discardable.} =
        return this.ftpPassword

method getTestFtp*(this: BasicStoreFront): string {.discardable.} =
        return this.testFtp

method getTestFtpUserName*(this: BasicStoreFront): string {.discardable.} =
        return this.testFtpUserName

method getTestFtpPassword*(this: BasicStoreFront): string {.discardable.} =
        return this.testFtpPassword

method getFtpPath*(this: BasicStoreFront): string {.discardable.} =
        return this.ftpPath

method getTestFtpPath*(this: BasicStoreFront): string {.discardable.} =
        return this.testFtpPath

method getTimeCreated*(this: BasicStoreFront): string {.discardable.} =
        return this.timeCreated

method getLastModified*(this: BasicStoreFront): string {.discardable.} =
        return this.lastModified

