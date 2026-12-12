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
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/logic/system/security/licensing/LicenseType as LicenseTypeModule
export LicenseTypeModule

type
    AbeClientLicense* = ref object of AbeLicenseInterface
        hashtable*: ABHashtable
        id*: string
        servers*: BasicArrayList
        special*: string
        licenseType*: LicenseType

proc newAbeClientLicense*(hashtable: ABHashtable): AbeClientLicense
proc initAbeClientLicense*(this: AbeClientLicense, hashtable: ABHashtable)
proc hasRequiredKeys*(t: typedesc[AbeClientLicense], resultHashtable: ABHashtable): bool {.discardable.}
method hasKey*(this: AbeClientLicense): bool {.discardable.}
method getKey*(this: AbeClientLicense, keyName: string): string {.discardable.}
method getLicenseId*(this: AbeClientLicense): string {.discardable.}
method getServers*(this: AbeClientLicense): BasicArrayList {.discardable.}
method isValid*(this: AbeClientLicense): bool {.discardable.}
method toString*(this: AbeClientLicense): string {.discardable.}
method setSpecial*(this: AbeClientLicense, special: string) {.base.}
method getSpecial*(this: AbeClientLicense): string {.discardable.}
method getLicenseType*(this: AbeClientLicense): LicenseType {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationData as AbeClientInformationDataModule
export AbeClientInformationDataModule
import org/allbinary/logic/system/security/licensing/LicenseTypeFactory as LicenseTypeFactoryModule
export LicenseTypeFactoryModule


# Java field initializers run after the base initializer
proc initFieldsAbeClientLicense(this: AbeClientLicense) =
    
    
    
    this.special = ""
    
    discard

proc initAbeClientLicense*(this: AbeClientLicense, hashtable: ABHashtable) =
        this.initFieldsAbeClientLicense()
        this.hashtable = StdUtil.getInstance().createHashtable()
        var abeClientInformationData: AbeClientInformationData = AbeClientInformationData.getInstance()
        var keyValue: JObject = JObject(JObject(hashtable.get(abeClientInformationData.KEY)))
        if (not jIsNil(keyValue)):
            if (keyValue of JBoxedString):
                this.hashtable.put(abeClientInformationData.KEY, keyValue)
        this.id = jCastString(hashtable.get(abeClientInformationData.LICENSEID))
        var vector: BasicArrayList = BasicArrayList(JObject(hashtable.get(abeClientInformationData.LICENSESERVERS)))
        this.servers = newBasicArrayListD()
        var size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.servers.add(vector.get(index))
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.setSpecial(stringUtil.getNonNull(jCastString(hashtable.get(abeClientInformationData.SPECIAL))))
        var licenseTypeString: string = stringUtil.getNonNull(jCastString(hashtable.get(abeClientInformationData.LICENSE_TYPE)))
        this.licenseType = LicenseTypeFactory.getInstance().getInstance(licenseTypeString)

proc newAbeClientLicense*(hashtable: ABHashtable): AbeClientLicense =
    result = jnewNamed(AbeClientLicense(), "org.allbinary.logic.system.security.licensing.AbeClientLicense")
    initAbeClientLicense(result, hashtable)

proc hasRequiredKeys*(t: typedesc[AbeClientLicense], resultHashtable: ABHashtable): bool {.discardable.} =
        let abeClientInformationData: AbeClientInformationData = AbeClientInformationData.getInstance()
        if resultHashtable.containsKey(abeClientInformationData.LICENSEID) and resultHashtable.containsKey(abeClientInformationData.LICENSESERVERS) and resultHashtable.containsKey(abeClientInformationData.KEY) and resultHashtable.containsKey(abeClientInformationData.LICENSE_TYPE):
            return true
        else:
            return false

method hasKey*(this: AbeClientLicense): bool {.discardable.} =
        return this.isValid()

method getKey*(this: AbeClientLicense, keyName: string): string {.discardable.} =
        return jCastString(this.hashtable.get(keyName))

method getLicenseId*(this: AbeClientLicense): string {.discardable.} =
        return this.id

method getServers*(this: AbeClientLicense): BasicArrayList {.discardable.} =
        return this.servers

method isValid*(this: AbeClientLicense): bool {.discardable.} =
        let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isEmpty(this.getKey(AbeClientInformationData.getInstance().KEY))):
            return true
        return false

method toString*(this: AbeClientLicense): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        let BREAK: string = "<br/>"
        stringBuffer.append("License Id: ")
        stringBuffer.append(this.getLicenseId())
        stringBuffer.append(BREAK)
        stringBuffer.append("Is Valid: ")
        stringBuffer.appendboolean(this.isValid())
        stringBuffer.append(BREAK)
        stringBuffer.append("Keys: ")
        stringBuffer.append(this.hashtable.toString())
        stringBuffer.append(BREAK)
        var serverVector: BasicArrayList = this.getServers()
        var size: int32 = serverVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextServerString: string = jCastString(serverVector.get(index))
                stringBuffer.append("Server: ")
                stringBuffer.append(nextServerString)
                stringBuffer.append(BREAK)
        return stringBuffer.toString()

method setSpecial*(this: AbeClientLicense, special: string) {.base.} =
        this.special = special

method getSpecial*(this: AbeClientLicense): string {.discardable.} =
        return this.special

method getLicenseType*(this: AbeClientLicense): LicenseType {.discardable.} =
        return this.licenseType

when defined(jStaticCheck):
    proc jStaticCheckAbeClientLicense() {.used.} =
        discard AbeClientLicense.hasRequiredKeys(default(ABHashtable))


