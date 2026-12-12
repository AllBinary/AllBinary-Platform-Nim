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
import java/io/BufferedReader as BufferedReaderModule
export BufferedReaderModule
import java/io/InputStreamReader as InputStreamReaderModule
export InputStreamReaderModule
import org/allbinary/business/init/LicenseInitInfo as LicenseInitInfoModule
export LicenseInitInfoModule
import java/io/File as FileModule
export FileModule
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/LineNumberReader as LineNumberReaderModule
export LineNumberReaderModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    SetLicenseInitInfo* = ref object of JObject
        vector*: BasicArrayList

proc newSetLicenseInitInfo*(options: JArray[string]): SetLicenseInitInfo
proc initSetLicenseInitInfo*(this: SetLicenseInitInfo, options: JArray[string])
method getLicenseInitInfo*(this: SetLicenseInitInfo): LicenseInitInfo {.base, discardable.}
method createNewLicenseInitInfo*(this: SetLicenseInitInfo, licenceServerVector: BasicArrayList) {.base.}
proc main*(t: typedesc[SetLicenseInitInfo], args: JArray[string])

import org/allbinary/business/init/LicenseInitInfoUtil as LicenseInitInfoUtilModule
export LicenseInitInfoUtilModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/system/security/licensing/PrintLicenseInitInfo as PrintLicenseInitInfoModule
export PrintLicenseInitInfoModule

var SetLicenseInitInfo_stdinputValue: BufferedReader
var SetLicenseInitInfo_stdinputSet = false
var SetLicenseInitInfo_stdinputFailed = false
proc stdinput*(t: typedesc[SetLicenseInitInfo]): BufferedReader =
    if not SetLicenseInitInfo_stdinputSet:
        SetLicenseInitInfo_stdinputSet = true
        try:
            SetLicenseInitInfo_stdinputValue = newBufferedReader(newInputStreamReader(System.`in`))
        except JException:
            SetLicenseInitInfo_stdinputFailed = true
            raise
    elif SetLicenseInitInfo_stdinputFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SetLicenseInitInfo")
    SetLicenseInitInfo_stdinputValue
proc `stdinput=`*(t: typedesc[SetLicenseInitInfo], value: BufferedReader) =
    SetLicenseInitInfo_stdinputSet = true
    SetLicenseInitInfo_stdinputValue = value


# Java field initializers run after the base initializer
proc initFieldsSetLicenseInitInfo(this: SetLicenseInitInfo) =
    this.vector = newBasicArrayListD()
    discard

proc initSetLicenseInitInfo*(this: SetLicenseInitInfo, options: JArray[string]) =
        this.initFieldsSetLicenseInitInfo()
        LicenseInitInfoUtil.getInstance().setFilePath(jstr(PrintLicenseInitInfo.PATH) & jstr(PATH_GLOBALS.getInstance().INIT_PATH))
        block:
            var index: int32 = 1
            while index < options.length:
                defer: index = index +% 1
                this.vector.add(options[index])

proc newSetLicenseInitInfo*(options: JArray[string]): SetLicenseInitInfo =
    result = jnewNamed(SetLicenseInitInfo(), "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo")
    initSetLicenseInitInfo(result, options)

method getLicenseInitInfo*(this: SetLicenseInitInfo): LicenseInitInfo {.base, discardable.} =
        var licenseInitInfoUtil: LicenseInitInfoUtil = LicenseInitInfoUtil.getInstance()
        if FileFactory.getInstance().isFile(licenseInitInfoUtil.INITFILENAME):
            return licenseInitInfoUtil.read()
        else:
            return newLicenseInitInfo()

method createNewLicenseInitInfo*(this: SetLicenseInitInfo, licenceServerVector: BasicArrayList) {.base.} =
        try:
            if (jIsNil(licenceServerVector)):
                raise newJException("Exception", "null BasicArrayList Passed - Just Make Empty if you want")
            var licenseInitInfo: LicenseInitInfo = this.getLicenseInitInfo()
            echo jstr("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            licenseInitInfo.clearServers()
            var file: JFile = newJFile(jstr(PrintLicenseInitInfo.PATH) & jstr("licenseservers.txt"))
            var reader: FileReader = newFileReader(file)
            var lineNumberReader: LineNumberReader = newLineNumberReader(reader)
            while lineNumberReader.ready():
                licenseInitInfo.addServer(lineNumberReader.readLine())
            LicenseInitInfoUtil.getInstance().write(licenseInitInfo)
            LicenseInitInfoUtil.getInstance().read()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            echo jstr(jstr("Error: ") & jstr(e))
            e.printStackTrace()

proc main*(t: typedesc[SetLicenseInitInfo], args: JArray[string]) =
        var initInfo: SetLicenseInitInfo = newSetLicenseInitInfo(args)
        initInfo.createNewLicenseInitInfo(newBasicArrayListD())

when defined(jStaticCheck):
    proc jStaticCheckSetLicenseInitInfo() {.used.} =
        SetLicenseInitInfo.main(default(JArray[string]))
        discard SetLicenseInitInfo.stdinput


when defined(jClinits):
    proc jclinitSetLicenseInitInfo*() =
        discard SetLicenseInitInfo.stdinput


