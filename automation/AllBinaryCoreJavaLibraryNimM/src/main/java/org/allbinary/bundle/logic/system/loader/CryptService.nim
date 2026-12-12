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
# package org.allbinary.bundle.logic.system.loader

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/AbCryptUtil as AbCryptUtilModule
export AbCryptUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    CryptService* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abCryptUtil*: AbCryptUtil

proc newCryptService*(): CryptService
proc initCryptService*(this: CryptService)
method getDecryptedInputStream*(this: CryptService, abeClientInformation: AbeClientInformationInterface, name: string, inputStream: InputStream): InputStream {.base, discardable.}
method showLicenseDialog*(this: CryptService, abeClientInformation: AbeClientInformationInterface, e: JException) {.base.}

import org/allbinary/globals/Globals as GlobalsModule
export GlobalsModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogModule
export BasicTextJDialogModule
import org/allbinary/gui/dialog/ExitCloseListener as ExitCloseListenerModule
export ExitCloseListenerModule
import org/allbinary/logic/system/security/AbKeys as AbKeysModule
export AbKeysModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterfaceFactory as AbeLicenseInterfaceFactoryModule
export AbeLicenseInterfaceFactoryModule
import org/allbinary/logic/system/security/licensing/AbeNoLicense as AbeNoLicenseModule
export AbeNoLicenseModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


# Java field initializers run after the base initializer
proc initFieldsCryptService(this: CryptService) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abCryptUtil = AbCryptUtil.getInstance()
    discard

proc initCryptService*(this: CryptService) =
        this.initFieldsCryptService()
        Globals.getInstance().init(jClassName(this).getClassLoader(), "./")
        this.logUtil.putF(jstr("Set Globals: ") & jstr(URLGLOBALS.getWebappPath()), this, this.commonStrings.CONSTRUCTOR)

proc newCryptService*(): CryptService =
    result = jnewNamed(CryptService(), "org.allbinary.bundle.logic.system.loader.CryptService")
    initCryptService(result)

method getDecryptedInputStream*(this: CryptService, abeClientInformation: AbeClientInformationInterface, name: string, inputStream: InputStream): InputStream {.base, discardable.} =
        try:
            let key: string = AbKeys.getInstance().getKey(abeClientInformation, name)
            let decrypted: JArray[int8] = this.abCryptUtil.decrypt(inputStream, key)
            return newByteArrayInputStream(decrypted)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                this.showLicenseDialog(abeClientInformation, e)
            else:
                let e = jexception
                this.showLicenseDialog(abeClientInformation, e)
        return nil

method showLicenseDialog*(this: CryptService, abeClientInformation: AbeClientInformationInterface, e: JException) {.base.} =
        try:
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)
            let basicTextJDialog: BasicTextJDialog = newBasicTextJDialog(e.getMessage())
            try:
                let abeLicenseInterface: AbeLicenseInterface = AbeLicenseInterfaceFactory.getInstance().getLicenseInstance(abeClientInformation)
                if (not jSame(abeLicenseInterface, AbeNoLicense.getInstance())):
                    if abeLicenseInterface.isValid():
                        basicTextJDialog.setText("Subscription Invalid")
            except CatchableError as jcaught:
                let jexception = jToException(jcaught)
                if jCatches(jexception, "LicensingException"):
                    let e2 = LicensingException(jexception)
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e2)
                else:
                    raise jcaught
            basicTextJDialog.addCloseListener(newExitCloseListener())
            basicTextJDialog.setVisible(true)
        except CatchableError as jcaught:
            let e3 = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e3)

