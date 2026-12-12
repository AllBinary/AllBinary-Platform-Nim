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
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/logic/system/security/licensing/AbeClientInformation as AbeClientInformationModule
export AbeClientInformationModule

type
    MobileClientInformation* = ref object of AbeClientInformation

proc newMobileClientInformation*(name: string, version: string, specialName: string, shortName: string): MobileClientInformation
proc initMobileClientInformation*(this: MobileClientInformation, name: string, version: string, specialName: string, shortName: string)
method toHashtable*(this: MobileClientInformation): ABHashtable {.discardable.}

var MobileClientInformation_DESCValue: string
var MobileClientInformation_DESCSet = false
var MobileClientInformation_DESCFailed = false
proc DESC*(t: typedesc[MobileClientInformation]): string =
    if not MobileClientInformation_DESCSet:
        MobileClientInformation_DESCSet = true
        try:
            MobileClientInformation_DESCValue = "Mobile"
        except JException:
            MobileClientInformation_DESCFailed = true
            raise
    elif MobileClientInformation_DESCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MobileClientInformation")
    MobileClientInformation_DESCValue

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/registration/RegistrationConfiguration as RegistrationConfigurationModule
export RegistrationConfigurationModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/security/licensing/PartnerIdentifierFileUtil as PartnerIdentifierFileUtilModule
export PartnerIdentifierFileUtilModule

var MobileClientInformation_ANDROID_DESCValue: string
var MobileClientInformation_ANDROID_DESCSet = false
var MobileClientInformation_ANDROID_DESCFailed = false
proc ANDROID_DESC*(t: typedesc[MobileClientInformation]): string =
    if not MobileClientInformation_ANDROID_DESCSet:
        MobileClientInformation_ANDROID_DESCSet = true
        try:
            MobileClientInformation_ANDROID_DESCValue = jstr("Android") & jstr(MobileClientInformation.DESC)
        except JException:
            MobileClientInformation_ANDROID_DESCFailed = true
            raise
    elif MobileClientInformation_ANDROID_DESCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MobileClientInformation")
    MobileClientInformation_ANDROID_DESCValue


proc initMobileClientInformation*(this: MobileClientInformation, name: string, version: string, specialName: string, shortName: string) =
        initAbeClientInformation(this, name, version, newStringMaker().append(specialName).append(CommonSeps.getInstance().SPACE).append(PartnerIdentifierFileUtil.getInstance().get()).toString(), shortName)
        let string: string = this.getSpecialName()
        let number: string = jSubstring(string, jLength(string) -% 1)
        if (jIsNil(Integer.getInteger(number))):
            this.setHardSale(false)
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        if this.isHardSale():
            this.logUtil.putF("Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR)
            discard
        else:
            this.logUtil.putF("Don't Use Hard Coded Selling", this, commonStrings.CONSTRUCTOR)

proc newMobileClientInformation*(name: string, version: string, specialName: string, shortName: string): MobileClientInformation =
    result = jnewNamed(MobileClientInformation(), "org.allbinary.logic.system.security.licensing.MobileClientInformation")
    initMobileClientInformation(result, name, version, specialName, shortName)

method toHashtable*(this: MobileClientInformation): ABHashtable {.discardable.} =
        let hashtable: ABHashtable = procCall(AbeClientInformation(this).toHashtable())
        let registrationConfiguration: RegistrationConfiguration = RegistrationConfiguration.getInstance()
        hashtable.put(registrationConfiguration.NAME, registrationConfiguration.getRegistrationCode())
        return hashtable

when defined(jStaticCheck):
    proc jStaticCheckMobileClientInformation() {.used.} =
        discard MobileClientInformation.ANDROID_DESC


when defined(jClinits):
    proc jclinitMobileClientInformation*() =
        discard MobileClientInformation.ANDROID_DESC


when declared(newMobileClientInformationHook4):
    newMobileClientInformationHook4 = proc (name: string, version: string, specialName: string, shortName: string): AbeClientInformation = newMobileClientInformation(name, version, specialName, shortName)

