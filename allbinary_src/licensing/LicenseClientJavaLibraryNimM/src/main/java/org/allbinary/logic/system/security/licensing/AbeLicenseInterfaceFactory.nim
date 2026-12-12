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
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/util/Calendar as CalendarModule
export CalendarModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    AbeLicenseInterfaceFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        time*: int64
        check*: bool
        checkPeriod*: int32
        abeLicenseInterface*: AbeLicenseInterface

proc newAbeLicenseInterfaceFactory*(): AbeLicenseInterfaceFactory
proc initAbeLicenseInterfaceFactory*(this: AbeLicenseInterfaceFactory)
proc getInstance*(t: typedesc[AbeLicenseInterfaceFactory]): AbeLicenseInterfaceFactory {.discardable.}
method getLicenseInstance*(this: AbeLicenseInterfaceFactory, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.}
method get*(this: AbeLicenseInterfaceFactory, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.}
method isTimeToGetKey*(this: AbeLicenseInterfaceFactory): bool {.base, discardable.}
method setCheck*(this: AbeLicenseInterfaceFactory, check: bool) {.base.}
method isCheck*(this: AbeLicenseInterfaceFactory): bool {.base, discardable.}

import org/allbinary/logic/system/security/licensing/client/AbeLicenseClient as AbeLicenseClientModule
export AbeLicenseClientModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/system/security/licensing/AbeNoLicense as AbeNoLicenseModule
export AbeNoLicenseModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationData as AbeClientInformationDataModule
export AbeClientInformationDataModule

var AbeLicenseInterfaceFactory_SINGLETONValue: AbeLicenseInterfaceFactory
var AbeLicenseInterfaceFactory_SINGLETONSet = false
var AbeLicenseInterfaceFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[AbeLicenseInterfaceFactory]): AbeLicenseInterfaceFactory =
    if not AbeLicenseInterfaceFactory_SINGLETONSet:
        AbeLicenseInterfaceFactory_SINGLETONSet = true
        try:
            AbeLicenseInterfaceFactory_SINGLETONValue = newAbeLicenseInterfaceFactory()
        except JException:
            AbeLicenseInterfaceFactory_SINGLETONFailed = true
            raise
    elif AbeLicenseInterfaceFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbeLicenseInterfaceFactory")
    AbeLicenseInterfaceFactory_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsAbeLicenseInterfaceFactory(this: AbeLicenseInterfaceFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.time = 0'i64
    this.check = false
    this.checkPeriod = 36000000
    this.abeLicenseInterface = nil
    discard

proc getInstance*(t: typedesc[AbeLicenseInterfaceFactory]): AbeLicenseInterfaceFactory {.discardable.} =
        return AbeLicenseInterfaceFactory.SINGLETON

proc initAbeLicenseInterfaceFactory*(this: AbeLicenseInterfaceFactory) =
        this.initFieldsAbeLicenseInterfaceFactory()
        discard

proc newAbeLicenseInterfaceFactory*(): AbeLicenseInterfaceFactory =
    result = jnewNamed(AbeLicenseInterfaceFactory(), "org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory")
    initAbeLicenseInterfaceFactory(result)

method getLicenseInstance*(this: AbeLicenseInterfaceFactory, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.} =
        if this.isTimeToGetKey():
            return this.get(abeClientInformation)
        else:
            return this.abeLicenseInterface

method get*(this: AbeLicenseInterfaceFactory, abeClientInformation: AbeClientInformationInterface): AbeLicenseInterface {.base, discardable.} =
        try:
            this.logUtil.putF("Getting Keys", this, this.commonStrings.GET)
            this.abeLicenseInterface = AbeNoLicense.getInstance()
            var licenseClient: AbeLicenseClient = newAbeLicenseClient()
            this.abeLicenseInterface = licenseClient.get(abeClientInformation)
            if (not jIsNil(this.abeLicenseInterface)):
                this.logUtil.putF(jstr("Default Key: ") & jstr(this.abeLicenseInterface.getKey(AbeClientInformationData.getInstance().KEY)), this, this.commonStrings.GET)
            return this.abeLicenseInterface
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IOException"):
                let e = jexception
                this.logUtil.put("Licensing IO Error", this, this.commonStrings.GET, e)
                raise newLicensingException("License Server Connection Error")
            else:
                let e = jexception
                this.logUtil.put("Licensing Failure", this, this.commonStrings.GET, e)
                raise newLicensingException(jstr("Unknown License Failure: ") & jstr(jClassName(this)))

method isTimeToGetKey*(this: AbeLicenseInterfaceFactory): bool {.base, discardable.} =
        var calendar: Calendar = Calendar.getInstance()
        var currentTime: int64 = calendar.getTimeInMillis()
        if (jIsNil(this.abeLicenseInterface)) or (jSame(this.abeLicenseInterface, AbeNoLicense.getInstance())) or (not this.abeLicenseInterface.hasKey()) or this.isCheck() or currentTime -% int64(this.checkPeriod) > this.time:
            this.abeLicenseInterface = nil
            this.time = currentTime
            return true
        else:
            return false

method setCheck*(this: AbeLicenseInterfaceFactory, check: bool) {.base.} =
        this.check = check

method isCheck*(this: AbeLicenseInterfaceFactory): bool {.base, discardable.} =
        return this.check

when defined(jStaticCheck):
    proc jStaticCheckAbeLicenseInterfaceFactory() {.used.} =
        discard AbeLicenseInterfaceFactory.getInstance()
        discard AbeLicenseInterfaceFactory.SINGLETON


when defined(jClinits):
    proc jclinitAbeLicenseInterfaceFactory*() =
        discard AbeLicenseInterfaceFactory.SINGLETON


