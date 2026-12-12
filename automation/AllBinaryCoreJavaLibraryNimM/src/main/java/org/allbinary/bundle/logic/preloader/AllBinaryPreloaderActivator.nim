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
# package org.allbinary.bundle.logic.preloader

{.warning[UnusedImport]: off.}
import allbinary_java
import org/osgi/framework/BundleActivator as BundleActivatorModule
export BundleActivatorModule
import org/osgi/framework/BundleContext as BundleContextModule
export BundleContextModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    AllBinaryPreloaderActivator* = ref object of BundleActivator
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newAllBinaryPreloaderActivator*(): AllBinaryPreloaderActivator
proc initAllBinaryPreloaderActivator*(this: AllBinaryPreloaderActivator)
proc getBundleContext*(t: typedesc[AllBinaryPreloaderActivator]): BundleContext {.discardable.}
method start*(this: AllBinaryPreloaderActivator, context: BundleContext) {.base.}
method registerAsService*(this: AllBinaryPreloaderActivator) {.base.}
method stop*(this: AllBinaryPreloaderActivator, context: BundleContext) {.base.}

var AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEValue: string
var AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMESet = false
var AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEFailed = false
proc CRYPT_REGISTRY_NAMEPrivate*(t: typedesc[AllBinaryPreloaderActivator]): string =
    if not AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMESet:
        AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMESet = true
        try:
            AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEValue = "bundle.abcs.logic.system.loader.CryptService"
        except JException:
            AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEFailed = true
            raise
    elif AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryPreloaderActivator")
    AllBinaryPreloaderActivator_CRYPT_REGISTRY_NAMEValue

import org/osgi/framework/ServiceReference as ServiceReferenceModule
export ServiceReferenceModule
import org/osgi/framework/ServiceRegistration as ServiceRegistrationModule
export ServiceRegistrationModule
import org/allbinary/bundle/logic/system/loader/CryptServiceFactory as CryptServiceFactoryModule
export CryptServiceFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

var AllBinaryPreloaderActivator_contextValue: BundleContext
var AllBinaryPreloaderActivator_contextSet = false
var AllBinaryPreloaderActivator_contextFailed = false
proc context*(t: typedesc[AllBinaryPreloaderActivator]): BundleContext =
    if not AllBinaryPreloaderActivator_contextSet:
        AllBinaryPreloaderActivator_contextSet = true
        try:
            AllBinaryPreloaderActivator_contextValue = nil
        except JException:
            AllBinaryPreloaderActivator_contextFailed = true
            raise
    elif AllBinaryPreloaderActivator_contextFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryPreloaderActivator")
    AllBinaryPreloaderActivator_contextValue
proc `context=`*(t: typedesc[AllBinaryPreloaderActivator], value: BundleContext) =
    AllBinaryPreloaderActivator_contextSet = true
    AllBinaryPreloaderActivator_contextValue = value


# Java field initializers run after the base initializer
proc initFieldsAllBinaryPreloaderActivator(this: AllBinaryPreloaderActivator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initAllBinaryPreloaderActivator*(this: AllBinaryPreloaderActivator) =
        this.initFieldsAllBinaryPreloaderActivator()
        discard

proc newAllBinaryPreloaderActivator*(): AllBinaryPreloaderActivator =
    result = jnewNamed(AllBinaryPreloaderActivator(), "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator")
    initAllBinaryPreloaderActivator(result)

proc getBundleContext*(t: typedesc[AllBinaryPreloaderActivator]): BundleContext {.discardable.} =
        return AllBinaryPreloaderActivator.context

method start*(this: AllBinaryPreloaderActivator, context: BundleContext) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "start")
            AllBinaryPreloaderActivator.context = context
            this.registerAsService()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "start", e)
            raise e

method registerAsService*(this: AllBinaryPreloaderActivator) {.base.} =
        let properties: ABHashtable = StdUtil.getInstance().createHashtable()
        let serviceRegistration: ServiceRegistration = AllBinaryPreloaderActivator.context.registerService(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAMEPrivate, newCryptServiceFactory(), properties)
        var serviceReference: ServiceReference = serviceRegistration.getReference()
        serviceReference = AllBinaryPreloaderActivator.context.getServiceReference(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAMEPrivate)
        if (jIsNil(serviceReference)):
            raise newJException("Exception", "No Such Service Reference")

method stop*(this: AllBinaryPreloaderActivator, context: BundleContext) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, "stop")

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryPreloaderActivator() {.used.} =
        discard AllBinaryPreloaderActivator.getBundleContext()
        discard AllBinaryPreloaderActivator.context


when defined(jClinits):
    proc jclinitAllBinaryPreloaderActivator*() =
        discard AllBinaryPreloaderActivator.context


