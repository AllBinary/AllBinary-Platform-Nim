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
# package org.allbinary.input.automation.module.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/io/File as FileModule
export FileModule
import java/io/FileFilter as FileFilterModule
export FileFilterModule
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/net/URL as URLModule
export URLModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import java/util/jar/JarInputStream as JarInputStreamModule
export JarInputStreamModule
import java/util/jar/Manifest as ManifestModule
export ManifestModule
import org/osgi/framework/Bundle as BundleModule
export BundleModule
import bundle/input/automation/InputAutomationBundleActivator as InputAutomationBundleActivatorModule
export InputAutomationBundleActivatorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    InputAutomationNewBundleRunnable* = ref object of RunnableInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        inputAutomationBundleActivator*: InputAutomationBundleActivator
        running*: bool
        fileBasicArrayList*: BasicArrayList

proc newInputAutomationNewBundleRunnable*(inputAutomationBundleActivator: InputAutomationBundleActivator): InputAutomationNewBundleRunnable
proc initInputAutomationNewBundleRunnable*(this: InputAutomationNewBundleRunnable, inputAutomationBundleActivator: InputAutomationBundleActivator)
method setThread*(this: InputAutomationNewBundleRunnable, thread: JThread)
method isRunning*(this: InputAutomationNewBundleRunnable): bool {.discardable.}
method setRunning*(this: InputAutomationNewBundleRunnable, running: bool)
method updateModules*(this: InputAutomationNewBundleRunnable)
method getAllJarSymbolicNameHashMap*(this: InputAutomationNewBundleRunnable): HashMap {.discardable.}
method getJarModuleFileBasicArrayList*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.}
method getInstalledJarSymbolicNameBasicArrayList*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.}
method isInstalled*(this: InputAutomationNewBundleRunnable, symbolicName: string): bool {.discardable.}
method findNewModules*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.}
method install*(this: InputAutomationNewBundleRunnable, url: URL): Bundle {.discardable.}
method run*(this: InputAutomationNewBundleRunnable)

var InputAutomationNewBundleRunnable_FILEValue: string
var InputAutomationNewBundleRunnable_FILESet = false
var InputAutomationNewBundleRunnable_FILEFailed = false
proc FILE*(t: typedesc[InputAutomationNewBundleRunnable]): string =
    if not InputAutomationNewBundleRunnable_FILESet:
        InputAutomationNewBundleRunnable_FILESet = true
        try:
            InputAutomationNewBundleRunnable_FILEValue = "file:"
        except JException:
            InputAutomationNewBundleRunnable_FILEFailed = true
            raise
    elif InputAutomationNewBundleRunnable_FILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationNewBundleRunnable")
    InputAutomationNewBundleRunnable_FILEValue

var InputAutomationNewBundleRunnable_JAR_DIR_PROPValue: string
var InputAutomationNewBundleRunnable_JAR_DIR_PROPSet = false
var InputAutomationNewBundleRunnable_JAR_DIR_PROPFailed = false
proc JAR_DIR_PROPPrivate*(t: typedesc[InputAutomationNewBundleRunnable]): string =
    if not InputAutomationNewBundleRunnable_JAR_DIR_PROPSet:
        InputAutomationNewBundleRunnable_JAR_DIR_PROPSet = true
        try:
            InputAutomationNewBundleRunnable_JAR_DIR_PROPValue = "org.knopflerfish.gosg.jars"
        except JException:
            InputAutomationNewBundleRunnable_JAR_DIR_PROPFailed = true
            raise
    elif InputAutomationNewBundleRunnable_JAR_DIR_PROPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationNewBundleRunnable")
    InputAutomationNewBundleRunnable_JAR_DIR_PROPValue

var InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue: string
var InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet = false
var InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHFailed = false
proc INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHPrivate*(t: typedesc[InputAutomationNewBundleRunnable]): string =
    if not InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet:
        InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet = true
        try:
            InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue = "ia/auto"
        except JException:
            InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHFailed = true
            raise
    elif InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationNewBundleRunnable")
    InputAutomationNewBundleRunnable_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue

var InputAutomationNewBundleRunnable_MODULES_START_LEVELValue: int32
var InputAutomationNewBundleRunnable_MODULES_START_LEVELSet = false
var InputAutomationNewBundleRunnable_MODULES_START_LEVELFailed = false
proc MODULES_START_LEVELPrivate*(t: typedesc[InputAutomationNewBundleRunnable]): int32 =
    if not InputAutomationNewBundleRunnable_MODULES_START_LEVELSet:
        InputAutomationNewBundleRunnable_MODULES_START_LEVELSet = true
        try:
            InputAutomationNewBundleRunnable_MODULES_START_LEVELValue = 8
        except JException:
            InputAutomationNewBundleRunnable_MODULES_START_LEVELFailed = true
            raise
    elif InputAutomationNewBundleRunnable_MODULES_START_LEVELFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationNewBundleRunnable")
    InputAutomationNewBundleRunnable_MODULES_START_LEVELValue

import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/osgi/framework/Constants as ConstantsModule
export ConstantsModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/logic/io/file/directory/SubDirectory as SubDirectoryModule
export SubDirectoryModule
import org/allbinary/logic/io/file/filter/BasicFileFilterUtil as BasicFileFilterUtilModule
export BasicFileFilterUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationNewBundleRunnable(this: InputAutomationNewBundleRunnable) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.running = false
    
    discard

proc initInputAutomationNewBundleRunnable*(this: InputAutomationNewBundleRunnable, inputAutomationBundleActivator: InputAutomationBundleActivator) =
        this.initFieldsInputAutomationNewBundleRunnable()
        this.inputAutomationBundleActivator = inputAutomationBundleActivator
        this.fileBasicArrayList = newBasicArrayListD()

proc newInputAutomationNewBundleRunnable*(inputAutomationBundleActivator: InputAutomationBundleActivator): InputAutomationNewBundleRunnable =
    result = jnewNamed(InputAutomationNewBundleRunnable(), "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable")
    initInputAutomationNewBundleRunnable(result, inputAutomationBundleActivator)

method setThread*(this: InputAutomationNewBundleRunnable, thread: JThread) =
        discard

method isRunning*(this: InputAutomationNewBundleRunnable): bool {.discardable.} =
        return this.running

method setRunning*(this: InputAutomationNewBundleRunnable, running: bool) =
        this.running = running

method updateModules*(this: InputAutomationNewBundleRunnable) =
        this.logUtil.putF(this.commonStrings.START, this, "updateModules")
        let list: BasicArrayList = this.findNewModules()
        let size: int32 = list.size()
        var bundle: Bundle = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bundle = this.install(URL(JObject(list.get(index))))
                if (not jIsNil(bundle)):
                    bundle.start(InputAutomationNewBundleRunnable.MODULES_START_LEVELPrivate)

method getAllJarSymbolicNameHashMap*(this: InputAutomationNewBundleRunnable): HashMap {.discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getAllJarSymbolicNameHashMap")
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let jarFileBasicArrayList: BasicArrayList = this.getJarModuleFileBasicArrayList()
        this.logUtil.putF(jstr("Jar Module Files: ") & jstr(jarFileBasicArrayList), this, "getAllJarSymbolicNameHashMap")
        let size: int32 = jarFileBasicArrayList.size()
        var file: JFile = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                file = JFile(JObject(jarFileBasicArrayList.get(index)))
                if (not file.isDirectory()):
                    let fileInputStream: FileInputStream = newFileInputStream(file)
                    let jarInputStream: JarInputStream = newJarInputStream(fileInputStream)
                    let manifest: Manifest = jarInputStream.getManifest()
                    if (jIsNil(manifest)):
                        discard
                    else:
                        var symbolicName: string = manifest.getMainAttributes().getValue(Constants.BUNDLE_SYMBOLICNAME)
                        if (not jIsNil(symbolicName)):
                            hashMap.put(symbolicName, newURL(jstr(InputAutomationNewBundleRunnable.FILE) & jstr(file.getAbsolutePath())))
        return hashMap

method getJarModuleFileBasicArrayList*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getJarModuleFileBasicArrayList")
        var baseJarPath: string = System.getProperty(InputAutomationNewBundleRunnable.JAR_DIR_PROPPrivate)
        if jStartsWith(baseJarPath, InputAutomationNewBundleRunnable.FILE):
            baseJarPath = jSubstring(baseJarPath, InputAutomationNewBundleRunnable.FILE.length())
        var jarFileFilter: FileFilter = BasicFileFilterUtil.getInstance(".jar")
        var path: string = jstr(baseJarPath) & jstr(InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHPrivate)
        this.logUtil.putF(jstr("Path: ") & jstr(path), this, "getJarModuleFileBasicArrayList")
        var file: JFile = newJFile(path)
        this.logUtil.putF(jstr(jstr(jstr("File: ") & jstr(file.getAbsolutePath())) & jstr(" isDirectory: ")) & jstr(file.isDirectory()), this, "getJarModuleFileBasicArrayList")
        return SubDirectory.getInstance().search(jarFileFilter, FileWrapperUtil.wrapFile(file))

method getInstalledJarSymbolicNameBasicArrayList*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getInstalledJarSymbolicNameBasicArrayList")
        var vector: BasicArrayList = newBasicArrayListD()
        var bundleContext: BundleContext = InputAutomationBundleActivator.getBundleContext()
        var bundleArray: JArray[Bundle] = bundleContext.getBundles()
        if (not jIsNil(bundleArray)):
            this.logUtil.putF(jstr("bundleArray: ") & jstr(bundleArray.length), this, "getInputAutomationModuleServices")
            block:
                var index: int32 = 0
                while index < bundleArray.length:
                    defer: index = index +% 1
                    var bundle: Bundle = bundleArray[index]
                    vector.add(bundle.getSymbolicName())
        return vector

method isInstalled*(this: InputAutomationNewBundleRunnable, symbolicName: string): bool {.discardable.} =
        this.logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(symbolicName), this, "isInstalled")
        let list: BasicArrayList = this.getInstalledJarSymbolicNameBasicArrayList()
        let size: int32 = list.size()
        var nextSymbolicName: string = ""
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                nextSymbolicName = jCastString(list.get(index))
                if jCompareTo(nextSymbolicName, symbolicName) == 0:
                    return true
        return false

method findNewModules*(this: InputAutomationNewBundleRunnable): BasicArrayList {.discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "findNewModules")
        var vector: BasicArrayList = newBasicArrayListD()
        var hashMap: HashMap = this.getAllJarSymbolicNameHashMap()
        this.logUtil.putF(jstr("All: ") & jstr(hashMap), this, "findNewModules")
        var set: Set = hashMap.keySet()
        let symbolicNameArray: JArray[JObject] = set.toArray()
        let size: int32 = symbolicNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var symbolicName: string = jCastString(symbolicNameArray[index])
                if (not this.isInstalled(symbolicName)):
                    vector.add(hashMap.get(symbolicName))
        return vector

method install*(this: InputAutomationNewBundleRunnable, url: URL): Bundle {.discardable.} =
        this.logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(url), this, "install")
        var bundleContext: BundleContext = InputAutomationBundleActivator.getBundleContext()
        return bundleContext.installBundle(url.toString())

method run*(this: InputAutomationNewBundleRunnable) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN)
            this.setRunning(true)
            var timeHelper: TimeDelayHelper = newTimeDelayHelper(1000)
            while this.isRunning():
                timeHelper.setStartTimeTNT()
                this.logUtil.putF(jstr(CommonLabels.getInstance().ELAPSED) & jstr(timeHelper.getElapsedTNT()), this, this.commonStrings.RUN)
                this.updateModules()
                break
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)

