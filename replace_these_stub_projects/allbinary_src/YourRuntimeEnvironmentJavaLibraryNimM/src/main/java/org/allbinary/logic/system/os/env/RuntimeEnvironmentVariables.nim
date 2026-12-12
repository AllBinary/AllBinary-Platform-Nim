# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Runtime as RuntimeModule
export RuntimeModule
import java/io/BufferedReader as BufferedReaderModule
export BufferedReaderModule
import java/io/InputStreamReader as InputStreamReaderModule
export InputStreamReaderModule
import java/util/Properties as PropertiesModule
export PropertiesModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    RuntimeEnvironmentVariables* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newRuntimeEnvironmentVariables*(): RuntimeEnvironmentVariables
proc initRuntimeEnvironmentVariables*(this: RuntimeEnvironmentVariables)
method getTest1*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method getVariable*(this: RuntimeEnvironmentVariables, `var`: string): string {.base, discardable.}
method get*(this: RuntimeEnvironmentVariables): Properties {.base, discardable.}
method getTempDir*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method getLibraryPath*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method getClassPath*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method updateLibraryPath*(this: RuntimeEnvironmentVariables, libPath: string) {.base.}
method getUserHome*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method getUserDir*(this: RuntimeEnvironmentVariables): string {.base, discardable.}
method set*(this: RuntimeEnvironmentVariables) {.base.}
method setVariable*(this: RuntimeEnvironmentVariables, `var`: string, val: string) {.base.}

import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule
import org/allbinary/logic/system/os/OperatingSystemFactory as OperatingSystemFactoryModule
export OperatingSystemFactoryModule
import org/allbinary/logic/system/os/OperatingSystems as OperatingSystemsModule
export OperatingSystemsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/system/os/env/Process as ProcessModule
export ProcessModule


# Java field initializers run after the base initializer
proc initFieldsRuntimeEnvironmentVariables(this: RuntimeEnvironmentVariables) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initRuntimeEnvironmentVariables*(this: RuntimeEnvironmentVariables) =
        this.initFieldsRuntimeEnvironmentVariables()
        discard

proc newRuntimeEnvironmentVariables*(): RuntimeEnvironmentVariables =
    result = jnewNamed(RuntimeEnvironmentVariables(), "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables")
    initRuntimeEnvironmentVariables(result)

method getTest1*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        return System.getProperty("java.java.home")

method getVariable*(this: RuntimeEnvironmentVariables, `var`: string): string {.base, discardable.} =
        var environmentVariables: Properties = this.get()
        return environmentVariables.getProperty(`var`)

method get*(this: RuntimeEnvironmentVariables): Properties {.base, discardable.} =
        try:
            var process: Process = nil
            var environmentVariables: Properties = newProperties()
            var operatingSystemInterface: GenericOperatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance()
            var osName: string = operatingSystemInterface.getName()
            var linuxCommand: string = "env"
            var windowsCommand: string = "cmd.exe /c set"
            var solarisCommand: string = linuxCommand
            var operatingSystems: OperatingSystems = OperatingSystems.getInstance()
            if jCompareTo(osName, operatingSystems.LINUX) == 0:
                process = Runtime.getRuntime().exec(linuxCommand)
                discard
            elif jIndexOf(osName, operatingSystems.WINDOWS) >= 0:
                process = Runtime.getRuntime().exec(windowsCommand)
                discard
            elif jCompareTo(osName, operatingSystems.SOLARIS) == 0:
                process = Runtime.getRuntime().exec(solarisCommand)
                discard
            else:
                raise newJException("Exception", "")
            var processInputStreamReader: InputStreamReader = newInputStreamReader(process.getInputStream())
            var bufferedReader: BufferedReader = newBufferedReader(processInputStreamReader)
            var keyValuePair: string = ""
            while (not jIsNil((jAssign(keyValuePair, bufferedReader.readLine())))):
                var index: int32 = jIndexOf(keyValuePair, uint16(ord('=')))
                var key: string = jSubstring(keyValuePair, 0, index)
                var value: string = jSubstring(keyValuePair, index +% 1)
                environmentVariables.put(key, value)
            return environmentVariables
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "get()", e)
            return nil

method getTempDir*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        try:
            return System.getProperty("java.io.tmpdir")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getTempDir()", e)
            return ""

method getLibraryPath*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        try:
            return System.getProperty("java.library.path")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getLibraryPath()", e)
            return ""

method getClassPath*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        try:
            return System.getProperty("java.class.path")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getClassPath()", e)
            return ""

method updateLibraryPath*(this: RuntimeEnvironmentVariables, libPath: string) {.base.} =
        try:
            var existingPath: string = this.getLibraryPath()
            System.setProperty("java.library.path", jstr(jstr(libPath) & jstr(":")) & jstr(existingPath))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateLibraryPath()", e)

method getUserHome*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        try:
            return System.getProperty("user.home")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getUserHome()", e)
            return ""

method getUserDir*(this: RuntimeEnvironmentVariables): string {.base, discardable.} =
        try:
            return System.getProperty("user.dir")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getUserDir()", e)
            return ""

method set*(this: RuntimeEnvironmentVariables) {.base.} =
        try:
            discard
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "get()", e)

method setVariable*(this: RuntimeEnvironmentVariables, `var`: string, val: string) {.base.} =
        try:
            var process: Process = nil
            var operatingSystemInterface: GenericOperatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance()
            var operatingSystems: OperatingSystems = OperatingSystems.getInstance()
            var osName: string = operatingSystemInterface.getName()
            var windowsCommand: string = jstr(jstr(jstr("cmd.exe /c set") & jstr(`var`)) & jstr("=")) & jstr(val)
            if jCompareTo(osName, operatingSystems.LINUX) == 0:
                raise newJException("Exception", "")
            elif jIndexOf(osName, operatingSystems.WINDOWS) >= 0:
                process = Runtime.getRuntime().exec(windowsCommand)
                discard
            elif jCompareTo(osName, operatingSystems.SOLARIS) == 0:
                raise newJException("Exception", "")
            else:
                raise newJException("Exception", "")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setVariable()", e)

