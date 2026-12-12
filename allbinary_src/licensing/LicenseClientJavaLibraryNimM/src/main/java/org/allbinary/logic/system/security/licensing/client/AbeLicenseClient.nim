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
# package org.allbinary.logic.system.security.licensing.client

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    AbeLicenseClient* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        MINSERVERS*: int32

proc newAbeLicenseClient*(): AbeLicenseClient
proc initAbeLicenseClient*(this: AbeLicenseClient)
method get*(this: AbeLicenseClient, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.}

import org/allbinary/business/init/LicenseInitInfo as LicenseInitInfoModule
export LicenseInitInfoModule
import org/allbinary/business/init/LicenseInitInfoUtil as LicenseInitInfoUtilModule
export LicenseInitInfoUtilModule
import org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient as XmlRpcAbeClientModule
export XmlRpcAbeClientModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/system/security/licensing/client/XmlRpcAbeLicenseRetrievalClient as XmlRpcAbeLicenseRetrievalClientModule
export XmlRpcAbeLicenseRetrievalClientModule


# Java field initializers run after the base initializer
proc initFieldsAbeLicenseClient(this: AbeLicenseClient) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.MINSERVERS = 3
    discard

proc initAbeLicenseClient*(this: AbeLicenseClient) =
        this.initFieldsAbeLicenseClient()
        discard

proc newAbeLicenseClient*(): AbeLicenseClient =
    result = jnewNamed(AbeLicenseClient(), "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient")
    initAbeLicenseClient(result)

method get*(this: AbeLicenseClient, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET)
            let xmlRpcAbeLicenseClient: XmlRpcAbeClient = newXmlRpcAbeLicenseRetrievalClient(abeClientInformation)
            let abeLicenseInterface: AbeLicenseInterface = AbeLicenseInterface(JObject(xmlRpcAbeLicenseClient.get(nil)))
            let licenseId: string = abeLicenseInterface.getLicenseId()
            let servers: BasicArrayList = abeLicenseInterface.getServers()
            var isNewLicenseId: bool = false
            var isBetterServerList: bool = false
            let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if stringValidationUtil.isEmpty(abeClientInformation.getLicenseId()) and (not abeClientInformation.isSameId(licenseId)):
                isNewLicenseId = true
            if servers.size() >= this.MINSERVERS and abeClientInformation.isLargerOrDifferentServerList(servers):
                isBetterServerList = true
            if isBetterServerList or isNewLicenseId:
                let initInfo: LicenseInitInfo = LicenseInitInfoUtil.getInstance().read()
                initInfo.setLicenseId(licenseId)
                initInfo.setServerList(servers)
                LicenseInitInfoUtil.getInstance().write(initInfo)
                abeClientInformation.init()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.GET)
            return abeLicenseInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

