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
import java/lang/reflect/Constructor as ConstructorModule
export ConstructorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    AbeFactory* = ref object of JObject
        logUtil*: LogUtil
        useCustomLoader*: bool

proc newAbeFactory*(): AbeFactory
proc initAbeFactory*(this: AbeFactory)
proc getInstance*(t: typedesc[AbeFactory]): AbeFactory {.discardable.}
method getInstance*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string): JObject {.base, discardable.}
method getInstance*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string, classes: JArray[string], params: JArray[JObject]): JObject {.base, discardable.}
method getClass*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string): string {.base, discardable.}

import org/allbinary/logic/java/anyType/ConstructorUtil as ConstructorUtilModule
export ConstructorUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/AbKeys as AbKeysModule
export AbKeysModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/system/loader/WebappClassLoaderInfo as WebappClassLoaderInfoModule
export WebappClassLoaderInfoModule
import org/allbinary/logic/system/loader/AbeClassLoader as AbeClassLoaderModule
export AbeClassLoaderModule

var AbeFactory_instanceValue: AbeFactory
var AbeFactory_instanceSet = false
var AbeFactory_instanceFailed = false
proc instance*(t: typedesc[AbeFactory]): AbeFactory =
    if not AbeFactory_instanceSet:
        AbeFactory_instanceSet = true
        try:
            AbeFactory_instanceValue = newAbeFactory()
        except JException:
            AbeFactory_instanceFailed = true
            raise
    elif AbeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbeFactory")
    AbeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbeFactory(this: AbeFactory) =
    this.logUtil = LogUtil.getInstance()
    this.useCustomLoader = false
    discard

proc getInstance*(t: typedesc[AbeFactory]): AbeFactory {.discardable.} =
        return AbeFactory.instance

proc initAbeFactory*(this: AbeFactory) =
        this.initFieldsAbeFactory()
        discard

proc newAbeFactory*(): AbeFactory =
    result = jnewNamed(AbeFactory(), "org.allbinary.logic.system.loader.AbeFactory")
    initAbeFactory(result)

method getInstance*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string): JObject {.base, discardable.} =
        try:
            return this.getClass(abeClientInformation, className).newInstance()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr("Failure for: ") & jstr(className), this, "getInstance(classname)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr("Failure for: ") & jstr(className), this, "getInstance(classname)", e)
                return nil

method getInstance*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string, classes: JArray[string], params: JArray[JObject]): JObject {.base, discardable.} =
        var constructor: Constructor = nil
        try:
            var parent: ClassLoader = WebappClassLoaderInfo.getLoader()
            if this.useCustomLoader:
                var loader: ClassLoader = newAbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className))
                var myClass: string = loader.loadClass(className)
                constructor = myClass.getConstructor(classes)
                return constructor.newInstance(params)
            else:
                var myClass: string = parent.loadClass(className)
                constructor = myClass.getConstructor(classes)
                return constructor.newInstance(params)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Failure for: ")
                    stringBuffer.append(className)
                    stringBuffer.append(CommonSeps.getInstance().SPACE)
                    stringBuffer.append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE))
                    this.logUtil.put(stringBuffer.toString(), this, "getInstance(className,params)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Failure for: ")
                    stringBuffer.append(className)
                    stringBuffer.append(CommonSeps.getInstance().SPACE)
                    stringBuffer.append(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE))
                    this.logUtil.put(stringBuffer.toString(), this, "getInstance(className,params)", e)
                return nil

method getClass*(this: AbeFactory, abeClientInformation: AbeClientInformationInterface, className: string): string {.base, discardable.} =
        try:
            var parent: ClassLoader = WebappClassLoaderInfo.getLoader()
            if this.useCustomLoader:
                var loader: ClassLoader = newAbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className))
                var c: string = loader.loadClass(className)
                return c
            else:
                var c: string = parent.loadClass(className)
                return c
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr("Failure for: ") & jstr(className), this, "getClass(className)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR):
                    this.logUtil.put(jstr("Failure for: ") & jstr(className), this, "getClass(className)", e)
                return nil

when defined(jStaticCheck):
    proc jStaticCheckAbeFactory() {.used.} =
        discard AbeFactory.getInstance()
        discard AbeFactory.instance


when defined(jClinits):
    proc jclinitAbeFactory*() =
        discard AbeFactory.instance


