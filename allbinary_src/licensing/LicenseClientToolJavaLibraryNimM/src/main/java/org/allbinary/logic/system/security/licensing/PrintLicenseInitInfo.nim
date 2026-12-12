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
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/business/init/LicenseInitInfo as LicenseInitInfoModule
export LicenseInitInfoModule

type
    PrintLicenseInitInfo* = ref object of JObject

proc newPrintLicenseInitInfo*(options: JArray[string]): PrintLicenseInitInfo
proc initPrintLicenseInitInfo*(this: PrintLicenseInitInfo, options: JArray[string])
method getLicenseInitInfo*(this: PrintLicenseInitInfo): LicenseInitInfo {.base, discardable.}
method printInitInfo*(this: PrintLicenseInitInfo) {.base.}
proc main*(t: typedesc[PrintLicenseInitInfo], args: JArray[string])

var PrintLicenseInitInfo_PATHValue: string
var PrintLicenseInitInfo_PATHSet = false
var PrintLicenseInitInfo_PATHFailed = false
proc PATH*(t: typedesc[PrintLicenseInitInfo]): string =
    if not PrintLicenseInitInfo_PATHSet:
        PrintLicenseInitInfo_PATHSet = true
        try:
            PrintLicenseInitInfo_PATHValue = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
        except JException:
            PrintLicenseInitInfo_PATHFailed = true
            raise
    elif PrintLicenseInitInfo_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PrintLicenseInitInfo")
    PrintLicenseInitInfo_PATHValue

import org/allbinary/business/init/LicenseInitInfoUtil as LicenseInitInfoUtilModule
export LicenseInitInfoUtilModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule


proc initPrintLicenseInitInfo*(this: PrintLicenseInitInfo, options: JArray[string]) =
        LicenseInitInfoUtil.getInstance().setFilePath(jstr(PrintLicenseInitInfo.PATH) & jstr(PATH_GLOBALS.getInstance().INIT_PATH))

proc newPrintLicenseInitInfo*(options: JArray[string]): PrintLicenseInitInfo =
    result = jnewNamed(PrintLicenseInitInfo(), "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo")
    initPrintLicenseInitInfo(result, options)

method getLicenseInitInfo*(this: PrintLicenseInitInfo): LicenseInitInfo {.base, discardable.} =
        let licenseInitInfoUtil: LicenseInitInfoUtil = LicenseInitInfoUtil.getInstance()
        if FileFactory.getInstance().isFile(licenseInitInfoUtil.getFilePath()):
            return licenseInitInfoUtil.read()
        else:
            echo jstr(jstr("No Licence File at: ") & jstr(licenseInitInfoUtil.getFilePath()))
            return newLicenseInitInfo()

method printInitInfo*(this: PrintLicenseInitInfo) {.base.} =
        try:
            let licenseInitInfo: LicenseInitInfo = this.getLicenseInitInfo()
            echo jstr(jstr("License ID: ") & jstr(licenseInitInfo.getLicenseId()))
            let list: BasicArrayList = licenseInitInfo.getServerList()
            let size: int32 = list.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    echo jstr(jstr("Lic Serv: ") & jstr(list.get(index)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            echo jstr(jstr("Error: ") & jstr(e))
            e.printStackTrace()

proc main*(t: typedesc[PrintLicenseInitInfo], args: JArray[string]) =
        let initInfo: PrintLicenseInitInfo = newPrintLicenseInitInfo(args)
        initInfo.printInitInfo()

when defined(jStaticCheck):
    proc jStaticCheckPrintLicenseInitInfo() {.used.} =
        PrintLicenseInitInfo.main(default(JArray[string]))


