#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/NullServiceReference as NullServiceReferenceModule
export NullServiceReferenceModule

type
    NullServiceReferenceFactory* = ref object of JObject
        NULL_SERVICE_REFERENCE*: NullServiceReference

proc newNullServiceReferenceFactory*(): NullServiceReferenceFactory
proc getInstance*(t: typedesc[NullServiceReferenceFactory]): NullServiceReferenceFactory {.discardable.}


var NullServiceReferenceFactory_instanceValue: NullServiceReferenceFactory
var NullServiceReferenceFactory_instanceSet = false
var NullServiceReferenceFactory_instanceFailed = false
proc instance*(t: typedesc[NullServiceReferenceFactory]): NullServiceReferenceFactory =
    if not NullServiceReferenceFactory_instanceSet:
        NullServiceReferenceFactory_instanceSet = true
        try:
            NullServiceReferenceFactory_instanceValue = newNullServiceReferenceFactory()
        except JException:
            NullServiceReferenceFactory_instanceFailed = true
            raise
    elif NullServiceReferenceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullServiceReferenceFactory")
    NullServiceReferenceFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsNullServiceReferenceFactory(this: NullServiceReferenceFactory) =
    this.NULL_SERVICE_REFERENCE = newNullServiceReference()
    discard

proc initNullServiceReferenceFactory*(this: NullServiceReferenceFactory) =
    this.initFieldsNullServiceReferenceFactory()

proc newNullServiceReferenceFactory*(): NullServiceReferenceFactory =
    result = jnewNamed(NullServiceReferenceFactory(), "org.osgi.framework.NullServiceReferenceFactory")
    initNullServiceReferenceFactory(result)

proc getInstance*(t: typedesc[NullServiceReferenceFactory]): NullServiceReferenceFactory {.discardable.} =
        return NullServiceReferenceFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckNullServiceReferenceFactory() {.used.} =
        discard NullServiceReferenceFactory.getInstance()
        discard NullServiceReferenceFactory.instance


when defined(jClinits):
    proc jclinitNullServiceReferenceFactory*() =
        discard NullServiceReferenceFactory.instance


