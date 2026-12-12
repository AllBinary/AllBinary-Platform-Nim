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
# package org.allbinary.business.category.properties.root.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/category/properties/root/store/RootStoreCategoryProperties as RootStoreCategoryPropertiesModule
export RootStoreCategoryPropertiesModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    RootStoreThemeCategoryProperties* = ref object of RootStoreCategoryProperties

proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface): RootStoreThemeCategoryProperties
proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreThemeCategoryProperties
proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreThemeCategoryProperties
proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreThemeCategoryProperties
proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface)
proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, abPath: AbPath)
proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, node: Node)
proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap)
method initPath*(this: RootStoreThemeCategoryProperties)

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface as TransformInfoHttpStoreInterfaceModule
export TransformInfoHttpStoreInterfaceModule


proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface) =
        initRootStoreCategoryProperties(this, transformInfoInterface)

proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface): RootStoreThemeCategoryProperties =
    result = jnewNamed(RootStoreThemeCategoryProperties(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties")
    initRootStoreThemeCategoryProperties(result, transformInfoInterface)

proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, abPath: AbPath) =
        initRootStoreCategoryProperties(this, transformInfoInterface, abPath)

proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreThemeCategoryProperties =
    result = jnewNamed(RootStoreThemeCategoryProperties(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties")
    initRootStoreThemeCategoryProperties(result, transformInfoInterface, abPath)

proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, node: Node) =
        initRootStoreCategoryProperties(this, transformInfoInterface, node)

proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreThemeCategoryProperties =
    result = jnewNamed(RootStoreThemeCategoryProperties(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties")
    initRootStoreThemeCategoryProperties(result, transformInfoInterface, node)

proc initRootStoreThemeCategoryProperties*(this: RootStoreThemeCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap) =
        initRootStoreCategoryProperties(this, transformInfoInterface, categoryPropertiesHashMap)

proc newRootStoreThemeCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreThemeCategoryProperties =
    result = jnewNamed(RootStoreThemeCategoryProperties(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties")
    initRootStoreThemeCategoryProperties(result, transformInfoInterface, categoryPropertiesHashMap)

method initPath*(this: RootStoreThemeCategoryProperties) =
        var transformInfoHttpStoreInterface: TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface(JObject(this.transformInfoInterface))
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName())
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(storeFrontInterface.getName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().THEMEPATH)
        var abPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        var httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(transformInfoHttpStoreInterface.getPageContext().getRequest()))
        this.webAppAbPath = newAbPath(jstr(httpServletRequest.getContextPath()) & jstr(abPath.toString()), StringUtil.getInstance().EMPTY_STRING)
        this.setRootFilePath(newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(abPath.toString()), StringUtil.getInstance().EMPTY_STRING))

when declared(newRootStoreThemeCategoryPropertiesHook1):
    newRootStoreThemeCategoryPropertiesHook1 = proc (transformInfoInterface: TransformInfoInterface): RootStoreCategoryProperties = newRootStoreThemeCategoryProperties(transformInfoInterface)

when declared(newRootStoreThemeCategoryPropertiesHook2):
    newRootStoreThemeCategoryPropertiesHook2 = proc (transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreCategoryProperties = newRootStoreThemeCategoryProperties(transformInfoInterface, abPath)

when declared(newRootStoreThemeCategoryPropertiesHook2):
    newRootStoreThemeCategoryPropertiesHook2 = proc (transformInfoInterface: TransformInfoInterface, node: Node): RootStoreCategoryProperties = newRootStoreThemeCategoryProperties(transformInfoInterface, node)

when declared(newRootStoreThemeCategoryPropertiesHook2):
    newRootStoreThemeCategoryPropertiesHook2 = proc (transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreCategoryProperties = newRootStoreThemeCategoryProperties(transformInfoInterface, categoryPropertiesHashMap)

