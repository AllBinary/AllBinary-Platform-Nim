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
# package org.allbinary

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

type
    AllBinaryAndroidGameInitializationUtil* = ref object of JObject

proc newAllBinaryAndroidGameInitializationUtil*(): AllBinaryAndroidGameInitializationUtil
proc init*(t: typedesc[AllBinaryAndroidGameInitializationUtil])

import org/allbinary/business/init/LicenseInitInfoUtil as LicenseInitInfoUtilModule
export LicenseInitInfoUtilModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/system/security/licensing/PartnerIdentifierFileUtil as PartnerIdentifierFileUtilModule
export PartnerIdentifierFileUtilModule
import org/allbinary/AndroidResources as AndroidResourcesModule
export AndroidResourcesModule


proc initAllBinaryAndroidGameInitializationUtil*(this: AllBinaryAndroidGameInitializationUtil) =
    discard

proc newAllBinaryAndroidGameInitializationUtil*(): AllBinaryAndroidGameInitializationUtil =
    result = jnewNamed(AllBinaryAndroidGameInitializationUtil(), "org.allbinary.AllBinaryAndroidGameInitializationUtil")
    initAllBinaryAndroidGameInitializationUtil(result)

proc init*(t: typedesc[AllBinaryAndroidGameInitializationUtil]) =
        let resourceUtil: ResourceUtil = ResourceUtil.getInstance()
        let androidResources: AndroidResources = AndroidResources.getInstance()
        let licenseInitInfoUtil: LicenseInitInfoUtil = LicenseInitInfoUtil.getInstance()
        resourceUtil.addResource(licenseInitInfoUtil.INITFILENAME, jValueOfInt(androidResources.raw.licenseinitdata))
        resourceUtil.addResource(PartnerIdentifierFileUtil.getInstance().FILE_NAME, jValueOfInt(androidResources.raw.partner))
        resourceUtil.addResource(licenseInitInfoUtil.ABOUT, jValueOfInt(androidResources.raw.about))

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryAndroidGameInitializationUtil() {.used.} =
        AllBinaryAndroidGameInitializationUtil.init()


