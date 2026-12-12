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
# package org.allbinary.logic.system.loader

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/util/Map as MapModule
export MapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/AbCryptUtil as AbCryptUtilModule
export AbCryptUtilModule

type
    AbeClassLoader* = ref object of ClassLoader
        logUtil*: LogUtil
        abCryptUtil*: AbCryptUtil
        LOAD_CLASS*: string
        ENCRYPTED_EXTENSION*: string
        key*: string

proc newAbeClassLoader*(parent: ClassLoader, key: string): AbeClassLoader
proc initAbeClassLoader*(this: AbeClassLoader, parent: ClassLoader, key: string)
method findLoadedClass1*(this: AbeClassLoader, name: string): string {.discardable.}
method loadClass*(this: AbeClassLoader, name: string): string {.discardable.}
method loadClass*(this: AbeClassLoader, name: string, resolve: bool): string {.discardable.}
method loadClassBytesFromFile*(this: AbeClassLoader, name: string): JArray[int8] {.discardable.}
method oldLoadClass*(this: AbeClassLoader, name: string, resolve: bool): string {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/LogBuffer as LogBufferModule
export LogBufferModule
import org/allbinary/logic/communication/log/LogFactory as LogFactoryModule
export LogFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/system/loader/NoClassDefFoundError as NoClassDefFoundErrorModule
export NoClassDefFoundErrorModule

var AbeClassLoader_classesValue: Map
var AbeClassLoader_classesSet = false
var AbeClassLoader_classesFailed = false
proc classes*(t: typedesc[AbeClassLoader]): Map =
    if not AbeClassLoader_classesSet:
        AbeClassLoader_classesSet = true
        try:
            AbeClassLoader_classesValue = StdUtil.getInstance().createHashMap()
        except JException:
            AbeClassLoader_classesFailed = true
            raise
    elif AbeClassLoader_classesFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbeClassLoader")
    AbeClassLoader_classesValue
proc `classes=`*(t: typedesc[AbeClassLoader], value: Map) =
    AbeClassLoader_classesSet = true
    AbeClassLoader_classesValue = value

var AbeClassLoader_PATHValue: string
var AbeClassLoader_PATHSet = false
proc PATH*(t: typedesc[AbeClassLoader]): string =
    if not AbeClassLoader_PATHSet:
        AbeClassLoader_PATHSet = true
    AbeClassLoader_PATHValue
proc `PATH=`*(t: typedesc[AbeClassLoader], value: string) =
    AbeClassLoader_PATHSet = true
    AbeClassLoader_PATHValue = value


# Java field initializers run after the base initializer
proc initFieldsAbeClassLoader(this: AbeClassLoader) =
    this.logUtil = LogUtil.getInstance()
    this.abCryptUtil = AbCryptUtil.getInstance()
    this.LOAD_CLASS = "loadClass"
    this.ENCRYPTED_EXTENSION = jstr(AbPathData.getInstance().EXTENSION_SEP) & jstr("abc")
    
    discard

proc initAbeClassLoader*(this: AbeClassLoader, parent: ClassLoader, key: string) =
        initClassLoader(this, parent)
        this.initFieldsAbeClassLoader()
        this.key = key
        AbeClassLoader.PATH = jstr(URLGLOBALS.getWebappPath()) & jstr("WEB-INF/classes/")

proc newAbeClassLoader*(parent: ClassLoader, key: string): AbeClassLoader =
    result = jnewNamed(AbeClassLoader(), "org.allbinary.logic.system.loader.AbeClassLoader")
    initAbeClassLoader(result, parent, key)

method findLoadedClass1*(this: AbeClassLoader, name: string): string {.discardable.} =
        return jCastString(AbeClassLoader.classes.get(name))

method loadClass*(this: AbeClassLoader, name: string): string {.discardable.} =
        return this.loadClass(name, false)

method loadClass*(this: AbeClassLoader, name: string, resolve: bool): string {.discardable.} =
        var loadedWith: string = "findLoadedClass1"
        var logBuffer: LogBuffer = newLogBuffer()
        try:
            var myClass: string = this.findLoadedClass1(name)
            if (jIsNil(myClass)):
                try:
                    loadedWith = "super.loadClass"
                    var normalClass: string = procCall(ClassLoader(this).loadClass(name, resolve))
                    if (not jIsNil(normalClass)):
                        return normalClass
                except CatchableError as jcaught:
                    let jexception = jToException(jcaught)
                    if jCatches(jexception, "ClassNotFoundException"):
                        let e = jexception
                        logBuffer.add(LogFactory.getInstance(jstr(jstr(jstr("Failed to Load Class: ") & jstr(name)) & jstr("\nwith: ")) & jstr(loadedWith), this, this.LOAD_CLASS, e))
                    else:
                        let e = jexception
                        logBuffer.add(LogFactory.getInstance(jstr(jstr(jstr("Failed to Load Class: ") & jstr(name)) & jstr("\nwith: ")) & jstr(loadedWith), this, this.LOAD_CLASS, e))
                    elif jCatches(jexception, "NoClassDefFoundError"):
                        let e = jexception
                        logBuffer.add(LogFactory.getInstanceF(jstr(jstr(jstr("NoClassDefFoundError Failed Loaded Class: ") & jstr(name)) & jstr("\nwith: ")) & jstr(loadedWith), this, this.LOAD_CLASS))
                var classBytes: JArray[int8] = this.loadClassBytesFromFile(name)
                if (jIsNil(classBytes)):
                    raise newJException("ClassNotFoundException", jstr(jstr(jstr("My Bytes not loaded for: ") & jstr(name)) & jstr("\nwith: ")) & jstr("loadClassBytes"))
                myClass = this.defineClass(name, classBytes, 0, classBytes.length)
                if (jIsNil(myClass)):
                    raise newJException("ClassNotFoundException", jstr(jstr(jstr("My Class Not Defineable for: ") & jstr(name)) & jstr("\nwith: ")) & jstr("loadClassBytes"))
                AbeClassLoader.classes.put(name, myClass)
                discard
            else:
                logBuffer.add(LogFactory.getInstanceF(jstr(jstr(jstr("Already Loaded: ") & jstr(name)) & jstr("\nwith: ")) & jstr(loadedWith), this, this.LOAD_CLASS))
            this.resolveClass(myClass)
            return myClass
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                logBuffer.logAll()
                this.logUtil.put(jstr(jstr(jstr("Failure loading: ") & jstr(name)) & jstr("\nwith: ")) & jstr(loadedWith), this, this.LOAD_CLASS, e)
            return nil

method loadClassBytesFromFile*(this: AbeClassLoader, name: string): JArray[int8] {.discardable.} =
        var `in`: FileInputStream = nil
        var cname: string = StringUtil.getInstance().EMPTY_STRING
        try:
            cname = jstr(jstr(AbeClassLoader.PATH) & jstr(jReplace(name, uint16(ord('.')), AbPathData.getInstance().SEPARATORCHAR))) & jstr(this.ENCRYPTED_EXTENSION)
            `in` = newFileInputStream(cname)
            let decrypted: JArray[int8] = this.abCryptUtil.decrypt(`in`, this.key)
            return decrypted
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IOException"):
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr(jstr(jstr("(Before LogBuffer Output) Failure loading Encrypted: ") & jstr(name)) & jstr(" File: ")) & jstr(cname), "AbeClassLoader", "loadClassBytes", e)
                StreamUtil.getInstance().close(`in`)
            else:
                let e = jexception
                let loadedWith: string = "loadClassBytes"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr(jstr(jstr(jstr(jstr("(Before LogBuffer Output) Failed to Loaded Class: ") & jstr(name)) & jstr(" File: ")) & jstr(cname)) & jstr("\nwith: ")) & jstr(loadedWith), this, "loadClassBytes", e)
            elif jCatches(jexception, "NoClassDefFoundError"):
                let e = jexception
                let loadedWith: string = "loadClassBytes"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.putF(jstr(jstr(jstr(jstr(jstr("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ") & jstr(name)) & jstr(" File: ")) & jstr(cname)) & jstr("\nwith: ")) & jstr(loadedWith), this, "loadClassBytes")
        return nil

method oldLoadClass*(this: AbeClassLoader, name: string, resolve: bool): string {.discardable.} =
        var loadedWith: string = "findLoadedClass1"
        try:
            var myClass: string = this.findLoadedClass1(name)
            if (jIsNil(myClass)):
                try:
                    loadedWith = "super.loadClass"
                    var normalClass: string = procCall(ClassLoader(this).loadClass(name, resolve))
                    if (not jIsNil(normalClass)):
                        return normalClass
                except CatchableError as jcaught:
                    let jexception = jToException(jcaught)
                    if jCatches(jexception, "ClassNotFoundException"):
                        let e = jexception
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER):
                            this.logUtil.putF(jstr(jstr(jstr("Failed Loaded Class: ") & jstr(name)) & jstr(" with: ")) & jstr(loadedWith), this, this.LOAD_CLASS)
                    else:
                        let e = jexception
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER):
                            this.logUtil.putF(jstr(jstr(jstr("Failed Loaded Class: ") & jstr(name)) & jstr(" with: ")) & jstr(loadedWith), this, this.LOAD_CLASS)
                    elif jCatches(jexception, "NoClassDefFoundError"):
                        let e = jexception
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER):
                            this.logUtil.putF(jstr(jstr(jstr("Failed Loaded Class: ") & jstr(name)) & jstr(" with: ")) & jstr(loadedWith), this, this.LOAD_CLASS)
                loadedWith = "loadClassBytes"
                var classBytes: JArray[int8] = this.loadClassBytesFromFile(name)
                if (jIsNil(classBytes)):
                    raise newJException("ClassNotFoundException", jstr("Bytes not loaded for: ") & jstr(name))
                myClass = this.defineClass(name, classBytes, 0, classBytes.length)
                if (jIsNil(myClass)):
                    raise newJException("ClassNotFoundException", jstr("Class Not Defineable for: ") & jstr(name))
                AbeClassLoader.classes.put(name, myClass)
                discard
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER):
                    this.logUtil.putF(jstr(jstr(jstr("Already Loaded: ") & jstr(name)) & jstr(" with: ")) & jstr(loadedWith), this, this.LOAD_CLASS)
            this.resolveClass(myClass)
            return myClass
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                this.logUtil.put(jstr("Failure loading: ") & jstr(name), "AbeClassLoader", this.LOAD_CLASS, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckAbeClassLoader() {.used.} =
        discard AbeClassLoader.classes
        discard AbeClassLoader.PATH


when defined(jClinits):
    proc jclinitAbeClassLoader*() =
        discard AbeClassLoader.classes
        discard AbeClassLoader.PATH


when declared(newAbeClassLoaderHook2):
    newAbeClassLoaderHook2 = proc (parent: ClassLoader, key: string): ClassLoader = newAbeClassLoader(parent, key)

