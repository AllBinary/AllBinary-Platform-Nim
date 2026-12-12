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
# package org.allbinary.business.user.modules.admin.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/modules/admin/configuration/AdminConfigurationInterface as AdminConfigurationInterfaceModule
export AdminConfigurationInterfaceModule

type
    AdminConfiguration* = ref object of AdminConfigurationInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        contextConfigurationInterface*: ContextConfigurationInterface

proc newAdminConfiguration*(): AdminConfiguration
proc newAdminConfiguration*(request: HttpServletRequest): AdminConfiguration
proc newAdminConfiguration*(storeHashMap: HashMap): AdminConfiguration
proc initAdminConfiguration*(this: AdminConfiguration)
proc initAdminConfiguration*(this: AdminConfiguration, request: HttpServletRequest)
proc initAdminConfiguration*(this: AdminConfiguration, storeHashMap: HashMap)
method getFormData*(this: AdminConfiguration, storeHashMap: HashMap) {.base.}
method write*(this: AdminConfiguration)
method getContextConfigurationInterface*(this: AdminConfiguration): ContextConfigurationInterface {.discardable.}
method setContextConfigurationInterface*(this: AdminConfiguration, contextConfigurationInterface: ContextConfigurationInterface)

import org/allbinary/business/context/configuration/ContextConfiguration as ContextConfigurationModule
export ContextConfigurationModule
import org/allbinary/business/context/configuration/ContextConfigurationData as ContextConfigurationDataModule
export ContextConfigurationDataModule
import org/allbinary/business/context/configuration/ContextConfigurationDomDocumentMapping as ContextConfigurationDomDocumentMappingModule
export ContextConfigurationDomDocumentMappingModule
import org/allbinary/business/context/configuration/ContextConfigurationInterfaceFactory as ContextConfigurationInterfaceFactoryModule
export ContextConfigurationInterfaceFactoryModule
import org/allbinary/business/context/configuration/ContextConfigurationPathUtil as ContextConfigurationPathUtilModule
export ContextConfigurationPathUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/control/crypt/file/CryptFileWriter as CryptFileWriterModule
export CryptFileWriterModule
import org/allbinary/business/user/modules/admin/configuration/AdminConfigurationData as AdminConfigurationDataModule
export AdminConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsAdminConfiguration(this: AdminConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initAdminConfiguration*(this: AdminConfiguration) =
        this.initFieldsAdminConfiguration()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.contextConfigurationInterface = ContextConfigurationInterfaceFactory.getInstance().getInstance(AdminConfigurationData.CONTEXTNAME)

proc newAdminConfiguration*(): AdminConfiguration =
    result = jnewNamed(AdminConfiguration(), "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration")
    initAdminConfiguration(result)

proc initAdminConfiguration*(this: AdminConfiguration, request: HttpServletRequest) =
        this.initFieldsAdminConfiguration()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.getFormData(newRequestParams(request).toHashMap())

proc newAdminConfiguration*(request: HttpServletRequest): AdminConfiguration =
    result = jnewNamed(AdminConfiguration(), "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration")
    initAdminConfiguration(result, request)

proc initAdminConfiguration*(this: AdminConfiguration, storeHashMap: HashMap) =
        this.initFieldsAdminConfiguration()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.getFormData(storeHashMap)

proc newAdminConfiguration*(storeHashMap: HashMap): AdminConfiguration =
    result = jnewNamed(AdminConfiguration(), "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration")
    initAdminConfiguration(result, storeHashMap)

method getFormData*(this: AdminConfiguration, storeHashMap: HashMap) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, "getFormData")
        this.setContextConfigurationInterface(ContextConfigurationInterface(JObject(newContextConfiguration(storeHashMap))))

method write*(this: AdminConfiguration) =
        var contextConfigurationDomDocumentMapping: ContextConfigurationDomDocumentMapping = newContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface())
        var cryptFileWriter: CryptFileWriter = newCryptFileWriter(ContextConfigurationData.getInstance().UNCRYPTED_EXTENSION, ContextConfigurationData.getInstance().ENCRYPTED_EXTENSION)
        cryptFileWriter.write(ContextConfigurationPathUtil.getAbPath(AdminConfigurationData.CONTEXTNAME), contextConfigurationDomDocumentMapping.toXmlDoc())

method getContextConfigurationInterface*(this: AdminConfiguration): ContextConfigurationInterface {.discardable.} =
        return this.contextConfigurationInterface

method setContextConfigurationInterface*(this: AdminConfiguration, contextConfigurationInterface: ContextConfigurationInterface) =
        this.contextConfigurationInterface = contextConfigurationInterface

