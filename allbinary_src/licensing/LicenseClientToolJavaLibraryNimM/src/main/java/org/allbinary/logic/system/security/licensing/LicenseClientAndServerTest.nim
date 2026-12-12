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
import java/io/File as FileModule
export FileModule
import java/io/FileReader as FileReaderModule
export FileReaderModule
import java/io/LineNumberReader as LineNumberReaderModule
export LineNumberReaderModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    LicenseClientAndServerTest* = ref object of JObject
        logUtil*: LogUtil
        vector*: BasicArrayList

proc newLicenseClientAndServerTest*(options: JArray[string]): LicenseClientAndServerTest
proc initLicenseClientAndServerTest*(this: LicenseClientAndServerTest, options: JArray[string])
method test*(this: LicenseClientAndServerTest) {.base.}
proc main*(t: typedesc[LicenseClientAndServerTest], args: JArray[string])

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/business/init/LicenseInitInfo as LicenseInitInfoModule
export LicenseInitInfoModule
import org/allbinary/business/init/LicenseInitInfoUtil as LicenseInitInfoUtilModule
export LicenseInitInfoUtilModule
import org/allbinary/logic/system/security/licensing/client/XmlRpcAbeLicenseRetrievalClient as XmlRpcAbeLicenseRetrievalClientModule
export XmlRpcAbeLicenseRetrievalClientModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/system/security/licensing/PrintLicenseInitInfo as PrintLicenseInitInfoModule
export PrintLicenseInitInfoModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterfaceFactory as AbeClientInformationInterfaceFactoryModule
export AbeClientInformationInterfaceFactoryModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsLicenseClientAndServerTest(this: LicenseClientAndServerTest) =
    this.logUtil = LogUtil.getInstance()
    this.vector = newBasicArrayListD()
    discard

proc initLicenseClientAndServerTest*(this: LicenseClientAndServerTest, options: JArray[string]) =
        this.initFieldsLicenseClientAndServerTest()
        LicenseInitInfoUtil.getInstance().setFilePath(jstr(PrintLicenseInitInfo.PATH) & jstr(PATH_GLOBALS.getInstance().INIT_PATH))
        block:
            var index: int32 = 1
            while index < options.length:
                defer: index = index +% 1
                this.vector.add(options[index])
        if options.length < 2:
            var file: JFile = newJFile(jstr(PrintLicenseInitInfo.PATH) & jstr("testlicenseservers.txt"))
            var reader: FileReader = newFileReader(file)
            var lineNumberReader: LineNumberReader = newLineNumberReader(reader)
            while lineNumberReader.ready():
                this.vector.add(lineNumberReader.readLine())

proc newLicenseClientAndServerTest*(options: JArray[string]): LicenseClientAndServerTest =
    result = jnewNamed(LicenseClientAndServerTest(), "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest")
    initLicenseClientAndServerTest(result, options)

method test*(this: LicenseClientAndServerTest) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        try:
            var list: BasicArrayList = newBasicArrayListD()
            let TESTING: string = "Testing with new licence:<br/>"
            let PROCESSING: string = "Processing: <br/>"
            let END: string = "<br/>End<br/>"
            let RESULT: string = "Test Result: "
            let size: int32 = this.vector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    stringBuffer.append(TESTING)
                    var serverName: string = jCastString(this.vector.get(index))
                    try:
                        var licenseInitInfo: LicenseInitInfo = newLicenseInitInfo()
                        licenseInitInfo.addServer(serverName)
                        LicenseInitInfoUtil.getInstance().write(licenseInitInfo)
                        var abeClientInformation: AbeClientInformationInterface = AbeClientInformationInterfaceFactory.getInstance()
                        var xmlRpcAbeLicenseClient: XmlRpcAbeLicenseRetrievalClient = newXmlRpcAbeLicenseRetrievalClient(abeClientInformation)
                        var abeLicenseInterface: AbeLicenseInterface = AbeLicenseInterface(JObject(xmlRpcAbeLicenseClient.get(nil)))
                        if (not jIsNil(abeLicenseInterface)):
                            stringBuffer.append(PROCESSING)
                            stringBuffer.append(abeLicenseInterface.toString())
                        stringBuffer.append(END)
                        this.logUtil.putF(jstr(RESULT) & jstr(stringBuffer.toString()), this, "test")
                        stringBuffer.delete(0, stringBuffer.length())
                    except CatchableError as jcaught:
                        let e = jToException(jcaught)
                        list.add(serverName)
                        this.logUtil.put(jstr("Test Error: ") & jstr(stringBuffer.toString()), this, "test", e)
            this.logUtil.putF(jstr(jstr(jstr("Total Servers Failed: ") & jstr(list.size())) & jstr(" Failed Servers: ")) & jstr(list.toString()), this, "test")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(jstr("Test Error: ") & jstr(stringBuffer.toString()), this, "test", e)

proc main*(t: typedesc[LicenseClientAndServerTest], args: JArray[string]) =
        try:
            var licensingTest: LicenseClientAndServerTest = newLicenseClientAndServerTest(args)
            licensingTest.test()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let logUtil: LogUtil = LogUtil.getInstance()
            logUtil.put(CommonStrings.getInstance().EXCEPTION, "main()", "main()", e)

when defined(jStaticCheck):
    proc jStaticCheckLicenseClientAndServerTest() {.used.} =
        LicenseClientAndServerTest.main(default(JArray[string]))


