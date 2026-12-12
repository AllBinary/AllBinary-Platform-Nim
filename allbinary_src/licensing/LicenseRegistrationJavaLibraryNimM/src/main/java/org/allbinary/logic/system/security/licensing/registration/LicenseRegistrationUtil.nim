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
# package org.allbinary.logic.system.security.licensing.registration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    LicenseRegistrationUtil* = ref object of JObject

proc newLicenseRegistrationUtil*(): LicenseRegistrationUtil
proc initLicenseRegistrationUtil*(this: LicenseRegistrationUtil)
proc process*(t: typedesc[LicenseRegistrationUtil], abeClientInformation: AbeClientInformationInterface, registrationId: string)

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/canvas/SpecialMessageUtil as SpecialMessageUtilModule
export SpecialMessageUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/logic/system/security/licensing/registration/RegistrationConfiguration as RegistrationConfigurationModule
export RegistrationConfigurationModule
import org/allbinary/logic/system/security/licensing/registration/XmlRpcRemoteLicenseRegistrationClient as XmlRpcRemoteLicenseRegistrationClientModule
export XmlRpcRemoteLicenseRegistrationClientModule


proc initLicenseRegistrationUtil*(this: LicenseRegistrationUtil) =
        discard
        discard

proc newLicenseRegistrationUtil*(): LicenseRegistrationUtil =
    result = jnewNamed(LicenseRegistrationUtil(), "org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil")
    initLicenseRegistrationUtil(result)

proc process*(t: typedesc[LicenseRegistrationUtil], abeClientInformation: AbeClientInformationInterface, registrationId: string) =
        try:
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.put(jstr(CommonLabels.getInstance().START_LABEL) & jstr("License Registration"), "LicenseRegistrationUtil", commonStrings.PROCESS)
            let registrationConfiguration: RegistrationConfiguration = RegistrationConfiguration.getInstance()
            registrationConfiguration.setRegistrationCode(registrationId)
            registrationConfiguration.write()
            let hashtable: ABHashtable = abeClientInformation.toHashtable()
            hashtable.put(RegistrationConfiguration.getInstance().NAME, registrationId)
            hashtable.put("message", SpecialMessageUtil.getInstance().get())
            newXmlRpcRemoteLicenseRegistrationClient(abeClientInformation).get(hashtable)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e)

when defined(jStaticCheck):
    proc jStaticCheckLicenseRegistrationUtil() {.used.} =
        LicenseRegistrationUtil.process(default(AbeClientInformationInterface), default(string))


