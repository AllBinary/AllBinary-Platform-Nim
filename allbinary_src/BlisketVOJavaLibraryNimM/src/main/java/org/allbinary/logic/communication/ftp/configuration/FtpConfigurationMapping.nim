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
# package org.allbinary.logic.communication.ftp.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationInterface as FtpConfigurationInterfaceModule
export FtpConfigurationInterfaceModule

type
    FtpConfigurationMapping* = ref object of TableMappingInterface
        ftpConfigurationInterface*: FtpConfigurationInterface

proc newFtpConfigurationMapping*(ftpConfigurationInterface: FtpConfigurationInterface): FtpConfigurationMapping
proc initFtpConfigurationMapping*(this: FtpConfigurationMapping, ftpConfigurationInterface: FtpConfigurationInterface)
method toHashMap*(this: FtpConfigurationMapping): HashMap {.discardable.}
method getKey*(this: FtpConfigurationMapping): JObject {.discardable.}
method toVector*(this: FtpConfigurationMapping): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationData as FtpConfigurationDataModule
export FtpConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsFtpConfigurationMapping(this: FtpConfigurationMapping) =
    
    discard

proc initFtpConfigurationMapping*(this: FtpConfigurationMapping, ftpConfigurationInterface: FtpConfigurationInterface) =
        this.initFieldsFtpConfigurationMapping()
        this.ftpConfigurationInterface = ftpConfigurationInterface

proc newFtpConfigurationMapping*(ftpConfigurationInterface: FtpConfigurationInterface): FtpConfigurationMapping =
    result = jnewNamed(FtpConfigurationMapping(), "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping")
    initFtpConfigurationMapping(result, ftpConfigurationInterface)

method toHashMap*(this: FtpConfigurationMapping): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(FtpConfigurationData.SERVER, this.ftpConfigurationInterface.getServer())
        hashMap.put(FtpConfigurationData.USERNAME, this.ftpConfigurationInterface.getUserName())
        hashMap.put(FtpConfigurationData.PASSWORD, this.ftpConfigurationInterface.getPassword())
        hashMap.put(FtpConfigurationData.PATH, this.ftpConfigurationInterface.getPath())
        return hashMap

method getKey*(this: FtpConfigurationMapping): JObject {.discardable.} =
        return FtpConfigurationData.NAME

method toVector*(this: FtpConfigurationMapping): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.ftpConfigurationInterface.getServer())
        vector.add(this.ftpConfigurationInterface.getUserName())
        vector.add(this.ftpConfigurationInterface.getPassword())
        vector.add(this.ftpConfigurationInterface.getPath())
        return vector

