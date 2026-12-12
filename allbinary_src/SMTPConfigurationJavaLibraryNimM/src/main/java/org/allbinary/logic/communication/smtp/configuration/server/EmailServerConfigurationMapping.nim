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
# package org.allbinary.logic.communication.smtp.configuration.server

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationInterface as EmailServerConfigurationInterfaceModule
export EmailServerConfigurationInterfaceModule

type
    EmailServerConfigurationMapping* = ref object of TableMappingInterface
        emailServerConfigurationInterface*: EmailServerConfigurationInterface

proc newEmailServerConfigurationMapping*(emailServerConfigurationInterface: EmailServerConfigurationInterface): EmailServerConfigurationMapping
proc initEmailServerConfigurationMapping*(this: EmailServerConfigurationMapping, emailServerConfigurationInterface: EmailServerConfigurationInterface)
method toHashMap*(this: EmailServerConfigurationMapping): HashMap {.discardable.}
method getKey*(this: EmailServerConfigurationMapping): JObject {.discardable.}
method toVector*(this: EmailServerConfigurationMapping): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/configuration/server/EmailServerConfigurationData as EmailServerConfigurationDataModule
export EmailServerConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsEmailServerConfigurationMapping(this: EmailServerConfigurationMapping) =
    
    discard

proc initEmailServerConfigurationMapping*(this: EmailServerConfigurationMapping, emailServerConfigurationInterface: EmailServerConfigurationInterface) =
        this.initFieldsEmailServerConfigurationMapping()
        this.emailServerConfigurationInterface = emailServerConfigurationInterface

proc newEmailServerConfigurationMapping*(emailServerConfigurationInterface: EmailServerConfigurationInterface): EmailServerConfigurationMapping =
    result = jnewNamed(EmailServerConfigurationMapping(), "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping")
    initEmailServerConfigurationMapping(result, emailServerConfigurationInterface)

method toHashMap*(this: EmailServerConfigurationMapping): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(EmailServerConfigurationData.SERVER, this.emailServerConfigurationInterface.getSmtpServer())
        hashMap.put(EmailServerConfigurationData.ACCOUNT, this.emailServerConfigurationInterface.getAccountName())
        hashMap.put(EmailServerConfigurationData.PASSWORD, this.emailServerConfigurationInterface.getPassword())
        return hashMap

method getKey*(this: EmailServerConfigurationMapping): JObject {.discardable.} =
        return EmailServerConfigurationData.NAME

method toVector*(this: EmailServerConfigurationMapping): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.emailServerConfigurationInterface.getSmtpServer())
        return vector

