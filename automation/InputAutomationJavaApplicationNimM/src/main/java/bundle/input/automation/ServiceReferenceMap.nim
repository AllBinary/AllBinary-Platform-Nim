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
# package bundle.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Collection as CollectionModule
export CollectionModule
import java/util/Map as MapModule
export MapModule
import java/util/Set as SetModule
export SetModule
import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule

type
    ServiceReferenceMap* = ref object of Map
        serviceReference*: ServiceReference

proc newServiceReferenceMap*(serviceReference: ServiceReference): ServiceReferenceMap
proc initServiceReferenceMap*(this: ServiceReferenceMap, serviceReference: ServiceReference)
method size*(this: ServiceReferenceMap): int32 {.discardable.}
method isEmpty*(this: ServiceReferenceMap): bool {.discardable.}
method containsKey*(this: ServiceReferenceMap, key: JObject): bool {.discardable.}
method containsValue*(this: ServiceReferenceMap, value: JObject): bool {.discardable.}
method get*(this: ServiceReferenceMap, key: JObject): JObject {.discardable.}
method put*(this: ServiceReferenceMap, key: JObject, value: JObject): JObject {.discardable.}
method remove*(this: ServiceReferenceMap, key: JObject): JObject {.discardable.}
method putAll*(this: ServiceReferenceMap, m: Map)
method clear*(this: ServiceReferenceMap)
method keySet*(this: ServiceReferenceMap): Set {.discardable.}
method values*(this: ServiceReferenceMap): Collection {.discardable.}
method entrySet*(this: ServiceReferenceMap): Set {.discardable.}
proc toString*(t: typedesc[ServiceReferenceMap], map: Map): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsServiceReferenceMap(this: ServiceReferenceMap) =
    
    discard

proc initServiceReferenceMap*(this: ServiceReferenceMap, serviceReference: ServiceReference) =
        this.initFieldsServiceReferenceMap()
        this.serviceReference = serviceReference

proc newServiceReferenceMap*(serviceReference: ServiceReference): ServiceReferenceMap =
    result = jnewNamed(ServiceReferenceMap(), "bundle.input.automation.ServiceReferenceMap")
    initServiceReferenceMap(result, serviceReference)

method size*(this: ServiceReferenceMap): int32 {.discardable.} =
        return -1

method isEmpty*(this: ServiceReferenceMap): bool {.discardable.} =
        return false

method containsKey*(this: ServiceReferenceMap, key: JObject): bool {.discardable.} =
        return false

method containsValue*(this: ServiceReferenceMap, value: JObject): bool {.discardable.} =
        return false

method get*(this: ServiceReferenceMap, key: JObject): JObject {.discardable.} =
        return this.serviceReference.getProperty(jCastString(key))

method put*(this: ServiceReferenceMap, key: JObject, value: JObject): JObject {.discardable.} =
        return nil

method remove*(this: ServiceReferenceMap, key: JObject): JObject {.discardable.} =
        return nil

method putAll*(this: ServiceReferenceMap, m: Map) =
        discard

method clear*(this: ServiceReferenceMap) =
        discard

method keySet*(this: ServiceReferenceMap): Set {.discardable.} =
        var keyStringArray: JArray[string] = this.serviceReference.getPropertyKeys()
        return nil

method values*(this: ServiceReferenceMap): Collection {.discardable.} =
        return nil

method entrySet*(this: ServiceReferenceMap): Set {.discardable.} =
        return nil

proc toString*(t: typedesc[ServiceReferenceMap], map: Map): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckServiceReferenceMap() {.used.} =
        discard ServiceReferenceMap.toString(default(Map))


