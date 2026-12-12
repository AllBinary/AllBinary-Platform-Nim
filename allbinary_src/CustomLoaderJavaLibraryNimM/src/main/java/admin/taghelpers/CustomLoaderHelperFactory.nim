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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    CustomLoaderHelperFactory* = ref object of TagHelperFactoryInterface

proc newCustomLoaderHelperFactory*(): CustomLoaderHelperFactory
proc initCustomLoaderHelperFactory*(this: CustomLoaderHelperFactory)
method getInstance*(this: CustomLoaderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}
method getInstance*(this: CustomLoaderHelperFactory, abeClientInformation: AbeClientInformationInterface): JObject {.base, discardable.}

var CustomLoaderHelperFactory_CLASSNAMEValue: string
var CustomLoaderHelperFactory_CLASSNAMESet = false
var CustomLoaderHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[CustomLoaderHelperFactory]): string =
    if not CustomLoaderHelperFactory_CLASSNAMESet:
        CustomLoaderHelperFactory_CLASSNAMESet = true
        try:
            CustomLoaderHelperFactory_CLASSNAMEValue = "admin.taghelpers.CustomLoaderHelper"
        except JException:
            CustomLoaderHelperFactory_CLASSNAMEFailed = true
            raise
    elif CustomLoaderHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomLoaderHelperFactory")
    CustomLoaderHelperFactory_CLASSNAMEValue

var CustomLoaderHelperFactory_FACTORYNAMEValue: string
var CustomLoaderHelperFactory_FACTORYNAMESet = false
var CustomLoaderHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[CustomLoaderHelperFactory]): string =
    if not CustomLoaderHelperFactory_FACTORYNAMESet:
        CustomLoaderHelperFactory_FACTORYNAMESet = true
        try:
            CustomLoaderHelperFactory_FACTORYNAMEValue = "CustomLoaderHelperFactory"
        except JException:
            CustomLoaderHelperFactory_FACTORYNAMEFailed = true
            raise
    elif CustomLoaderHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomLoaderHelperFactory")
    CustomLoaderHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCustomLoaderHelperFactory*(this: CustomLoaderHelperFactory) =
        discard
        discard

proc newCustomLoaderHelperFactory*(): CustomLoaderHelperFactory =
    result = jnewNamed(CustomLoaderHelperFactory(), "admin.taghelpers.CustomLoaderHelperFactory")
    initCustomLoaderHelperFactory(result)

method getInstance*(this: CustomLoaderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        let abeClientInformation: AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance()
        return HelperFactory.getInstance(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME, hashMap, pageContext)

method getInstance*(this: CustomLoaderHelperFactory, abeClientInformation: AbeClientInformationInterface): JObject {.base, discardable.} =
        return HelperFactory.getInstance(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME)

