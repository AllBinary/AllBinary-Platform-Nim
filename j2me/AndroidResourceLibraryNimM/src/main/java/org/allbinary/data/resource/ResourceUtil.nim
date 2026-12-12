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
# package org.allbinary.data.resource

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import android/app/Activity as ActivityModule
export ActivityModule
import android/content/Context as ContextModule
export ContextModule
import android/content/res/Resources as ResourcesModule
export ResourcesModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

#Android
type
    ResourceUtil* = ref object of JObject
        logUtil*: LogUtil
        context*: JObject
        resources*: JObject
        hashMap*: ABHashtable

proc newResourceUtil*(): ResourceUtil
proc initResourceUtil*(this: ResourceUtil)
proc getInstance*(t: typedesc[ResourceUtil]): ResourceUtil {.discardable.}
method setLoadingPaths*(this: ResourceUtil, path: string, ext: string) {.base.}
method getContext*(this: ResourceUtil): Context {.base, discardable.}
method setContextFromActivity*(this: ResourceUtil, activity: Activity) {.base.}
method setContext*(this: ResourceUtil, aContext: Context) {.base.}
method getResourceId*(this: ResourceUtil, resource: string): int32 {.base, discardable.}
method addResource*(this: ResourceUtil, resource: string, value: int32) {.base.}
method containsDuplicate*(this: ResourceUtil, resource: string, value: int32): bool {.base, discardable.}
method setResources*(this: ResourceUtil, resources: Resources) {.base.}
method getResourceAsStream*(this: ResourceUtil, resource: string): InputStream {.base, discardable.}

import org/allbinary/debug/DebugFactory as DebugFactoryModule
export DebugFactoryModule
import org/allbinary/debug/NoDebug as NoDebugModule
export NoDebugModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/HashtableUtil as HashtableUtilModule
export HashtableUtilModule

var ResourceUtil_instanceValue: ResourceUtil
var ResourceUtil_instanceSet = false
var ResourceUtil_instanceFailed = false
proc instance*(t: typedesc[ResourceUtil]): ResourceUtil =
    if not ResourceUtil_instanceSet:
        ResourceUtil_instanceSet = true
        try:
            ResourceUtil_instanceValue = newResourceUtil()
        except JException:
            ResourceUtil_instanceFailed = true
            raise
    elif ResourceUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ResourceUtil")
    ResourceUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsResourceUtil(this: ResourceUtil) =
    this.logUtil = LogUtil.getInstance()
    this.context = NullUtil.getInstance().NULL_OBJECT
    this.resources = NullUtil.getInstance().NULL_OBJECT
    this.hashMap = StdUtil.getInstance().createHashtable()
    discard

proc getInstance*(t: typedesc[ResourceUtil]): ResourceUtil {.discardable.} =
        return ResourceUtil.instance

proc initResourceUtil*(this: ResourceUtil) =
        this.initFieldsResourceUtil()
        discard

proc newResourceUtil*(): ResourceUtil =
    result = jnewNamed(ResourceUtil(), "org.allbinary.data.resource.ResourceUtil")
    initResourceUtil(result)

method setLoadingPaths*(this: ResourceUtil, path: string, ext: string) {.base.} =
        this.logUtil.putF(CommonStrings.getInstance().NOT_IMPLEMENTED, this, "setLoadingPaths")

method getContext*(this: ResourceUtil): Context {.base, discardable.} =
        return Context(JObject(this.context))

method setContextFromActivity*(this: ResourceUtil, activity: Activity) {.base.} =
        this.context = activity

method setContext*(this: ResourceUtil, aContext: Context) {.base.} =
        this.context = aContext

method getResourceId*(this: ResourceUtil, resource: string): int32 {.base, discardable.} =
        let value: int32 = jUnboxInteger(this.hashMap.get(resource))
        if DebugFactory.getInstance() != NoDebug.getInstance():
            PreLogUtil.put(newStringMaker().append(resource).append(CommonSeps.getInstance().COLON).append(value.toString()).toString(), this, "getResourceId")
        return value

method addResource*(this: ResourceUtil, resource: string, value: int32) {.base.} =
        if DebugFactory.getInstance() != NoDebug.getInstance():
            PreLogUtil.put(newStringMaker().append(resource).append(CommonSeps.getInstance().COLON).append(value.toString()).toString(), this, "addResource")
            if this.containsDuplicate(resource, value):
                ForcedLogUtil.log(newStringMaker().append("Found Duplicate Resource: ").append(resource).toString(), this)
        this.hashMap.put(resource, value)

method containsDuplicate*(this: ResourceUtil, resource: string, value: int32): bool {.base, discardable.} =
        var objectArray: JArray[JObject] = HashtableUtil.getInstance().getKeysAsArray(this.hashMap)
        block:
            var index: int32 = objectArray.length
            while jPreDecrement(index) >= 0:
                var integer: int32 = jUnboxInteger(this.hashMap.get(JObject(JObject(objectArray[index]))))
                if resource != objectArray[index]:
                    if value != integer:
                        if value.intValue() == integer.intValue():
                            return true
        return false

method setResources*(this: ResourceUtil, resources: Resources) {.base.} =
        this.logUtil.putF(newStringMaker().append("Resource Loader: ").append(jClassName(resources)).toString(), this, "setResources")
        this.resources = resources

method getResourceAsStream*(this: ResourceUtil, resource: string): InputStream {.base, discardable.} =
        let integer: int32 = jUnboxInteger(this.hashMap.get(resource))
        let id: int32 = integer.intValue()
        let resources: Resources = (Resources(JObject(this.resources)))
        let inputStream: InputStream = resources.openRawResource(id)
        if (not jIsNil(inputStream)):
            return inputStream
        return inputStream

when defined(jStaticCheck):
    proc jStaticCheckResourceUtil() {.used.} =
        discard ResourceUtil.getInstance()
        discard ResourceUtil.instance


when defined(jClinits):
    proc jclinitResourceUtil*() =
        discard ResourceUtil.instance


