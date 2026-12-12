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
# package org.allbinary.input.automation.robot

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/GraphicsDevice as GraphicsDeviceModule
export GraphicsDeviceModule
import java/awt/GraphicsEnvironment as GraphicsEnvironmentModule
export GraphicsEnvironmentModule
import java/util/Collection as CollectionModule
export CollectionModule
import java/util/Iterator as IteratorModule
export IteratorModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule

type
    InputRobotFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        hashtable*: ABHashtable
        helpSetListenerInterface*: HelpSetListener

proc newInputRobotFactory*(): InputRobotFactory
proc initInputRobotFactory*(this: InputRobotFactory)
proc getInstance*(t: typedesc[InputRobotFactory]): InputRobotFactory {.discardable.}
method addListener*(this: InputRobotFactory, helpSetListenerInterface: HelpSetListener) {.base.}
method add*(this: InputRobotFactory, inputRobotInterface: InputRobotInterface) {.base.}
method loadLibraries*(this: InputRobotFactory) {.base.}
proc loadLibraries*(t: typedesc[InputRobotFactory], collection: Collection)
proc loadLibrary*(t: typedesc[InputRobotFactory], inputRobotInterface: InputRobotInterface)
method unloadLibraries*(this: InputRobotFactory) {.base.}
method get*(this: InputRobotFactory): ABHashtable {.base, discardable.}
method get*(this: InputRobotFactory, name: string): InputRobotInterface {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/java/help/JavaHelpSetNotifier as JavaHelpSetNotifierModule
export JavaHelpSetNotifierModule
import org/allbinary/logic/java/anyType/InterfaceUtil as InterfaceUtilModule
export InterfaceUtilModule
import org/allbinary/logic/system/loader/SecuredNativeLibraryInterface as SecuredNativeLibraryInterfaceModule
export SecuredNativeLibraryInterfaceModule
import org/allbinary/input/automation/robot/InputRobot as InputRobotModule
export InputRobotModule

var InputRobotFactory_inputRobotFactoryValue: InputRobotFactory
var InputRobotFactory_inputRobotFactorySet = false
var InputRobotFactory_inputRobotFactoryFailed = false
proc inputRobotFactory*(t: typedesc[InputRobotFactory]): InputRobotFactory =
    if not InputRobotFactory_inputRobotFactorySet:
        InputRobotFactory_inputRobotFactorySet = true
        try:
            InputRobotFactory_inputRobotFactoryValue = newInputRobotFactory()
        except JException:
            InputRobotFactory_inputRobotFactoryFailed = true
            raise
    elif InputRobotFactory_inputRobotFactoryFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputRobotFactory")
    InputRobotFactory_inputRobotFactoryValue


# Java field initializers run after the base initializer
proc initFieldsInputRobotFactory(this: InputRobotFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.hashtable = StdUtil.getInstance().createHashtable()
    
    discard

proc getInstance*(t: typedesc[InputRobotFactory]): InputRobotFactory {.discardable.} =
        return InputRobotFactory.inputRobotFactory

proc initInputRobotFactory*(this: InputRobotFactory) =
        this.initFieldsInputRobotFactory()
        try:
            let graphenv: GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment()
            let screens: JArray[GraphicsDevice] = graphenv.getScreenDevices()
            var inputRobotInterface: InputRobotInterface = nil
            block:
                var i: int32 = 0
                while i < screens.length:
                    defer: i = i +% 1
                    inputRobotInterface = InputRobotInterface(JObject(newInputRobot(screens[i])))
                    this.logUtil.putF(jstr("Adding Robot: ") & jstr(inputRobotInterface.getName()), this, "getRobots")
                    this.get().put(inputRobotInterface.getName(), inputRobotInterface)
            this.logUtil.putF(jstr("Number Of Robots: ") & jstr(this.hashtable.size()), this, "getRobots")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR)

proc newInputRobotFactory*(): InputRobotFactory =
    result = jnewNamed(InputRobotFactory(), "org.allbinary.input.automation.robot.InputRobotFactory")
    initInputRobotFactory(result)

method addListener*(this: InputRobotFactory, helpSetListenerInterface: HelpSetListener) {.base.} =
        this.helpSetListenerInterface = helpSetListenerInterface

method add*(this: InputRobotFactory, inputRobotInterface: InputRobotInterface) {.base.} =
        this.logUtil.putF(jstr("Adding InputRobotInterface: ") & jstr(inputRobotInterface.getName()), this, "add")
        this.get().put(inputRobotInterface.getName(), inputRobotInterface)
        let helpSet: HelpSet = inputRobotInterface.getHelpSet()
        if (not jIsNil(this.helpSetListenerInterface)):
            if (not jIsNil(helpSet)):
                if (not JavaHelpSetNotifier.isNotified(helpSet)):
                    let helpSetEvent: HelpSetEvent = newHelpSetEvent(this, helpSet, HelpSetEvent.HELPSET_ADDED)
                    this.helpSetListenerInterface.helpSetAdded(helpSetEvent)
            else:
                this.logUtil.putF(jstr("Null HelpSet For: ") & jstr(inputRobotInterface.getName()), this, "add")
        else:
            this.logUtil.putF("No HelpSet Listener", this, "add")

method loadLibraries*(this: InputRobotFactory) {.base.} =
        let set: Set = this.get().keySet()
        this.logUtil.putF("Loading Libraries", this, "loadLibraries")
        let nameArray: JArray[JObject] = set.toArray()
        let size: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var inputRobotInterface: InputRobotInterface = InputRobotFactory.getInstance().get(jCastString(nameArray[index]))
                InputRobotFactory.loadLibrary(inputRobotInterface)

proc loadLibraries*(t: typedesc[InputRobotFactory], collection: Collection) =
        let logUtil: LogUtil = LogUtil.getInstance()
        logUtil.putF("Loading Libraries", "InputRobotFactory", "loadLibraries")
        let `iterator`: Iterator = collection.`iterator`()
        while `iterator`.hasNext():
            InputRobotFactory.loadLibrary(InputRobotInterface(JObject(`iterator`.next())))

proc loadLibrary*(t: typedesc[InputRobotFactory], inputRobotInterface: InputRobotInterface) =
        let logUtil: LogUtil = LogUtil.getInstance()
        if InterfaceUtil.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface):
            logUtil.putF(jstr("Loading Library: ") & jstr(inputRobotInterface.getName()), "InputRobotFactory", "loadLibraries")
            let securedNativeLibraryInterface: SecuredNativeLibraryInterface = SecuredNativeLibraryInterface(JObject(inputRobotInterface))
            securedNativeLibraryInterface.load()

method unloadLibraries*(this: InputRobotFactory) {.base.} =
        this.logUtil.putF("Unloading Libraries", this, "unloadLibraries")
        let set: Set = this.get().keySet()
        var inputRobotInterface: InputRobotInterface = nil
        let inputRobotArray: JArray[JObject] = set.toArray()
        let size: int32 = inputRobotArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                inputRobotInterface = this.get(jCastString(inputRobotArray[index]))
                if InterfaceUtil.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface):
                    this.logUtil.putF(jstr("Unloading Library: ") & jstr(inputRobotInterface.getName()), this, "unloadLibraries")
                    var securedNativeLibraryInterface: SecuredNativeLibraryInterface = SecuredNativeLibraryInterface(JObject(inputRobotInterface))
                    securedNativeLibraryInterface.unload()

method get*(this: InputRobotFactory): ABHashtable {.base, discardable.} =
        return this.hashtable

method get*(this: InputRobotFactory, name: string): InputRobotInterface {.base, discardable.} =
        this.logUtil.putF(jstr("Getting Robot: ") & jstr(name), this, "getRobots")
        return InputRobotInterface(JObject(this.hashtable.get(name)))

when defined(jStaticCheck):
    proc jStaticCheckInputRobotFactory() {.used.} =
        discard InputRobotFactory.getInstance()
        InputRobotFactory.loadLibraries(default(Collection))
        InputRobotFactory.loadLibrary(default(InputRobotInterface))
        discard InputRobotFactory.inputRobotFactory


when defined(jClinits):
    proc jclinitInputRobotFactory*() =
        discard InputRobotFactory.inputRobotFactory


