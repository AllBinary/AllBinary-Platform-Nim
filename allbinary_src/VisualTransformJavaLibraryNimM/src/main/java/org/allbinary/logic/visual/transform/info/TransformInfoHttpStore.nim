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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttp as TransformInfoHttpModule
export TransformInfoHttpModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface as TransformInfoHttpStoreInterfaceModule
export TransformInfoHttpStoreInterfaceModule

type
    TransformInfoHttpStore* = ref object of TransformInfoHttp
        logUtilOfTransformInfoHttpStore*: LogUtil

converter jAsTransformInfoHttpStoreInterface*(value: TransformInfoHttpStore): TransformInfoHttpStoreInterface = cast[TransformInfoHttpStoreInterface](value)
converter jAsTransformInfoHttpInterface*(value: TransformInfoHttpStore): TransformInfoHttpInterface = cast[TransformInfoHttpInterface](value)
converter jAsTransformInfoInterface*(value: TransformInfoHttpStore): TransformInfoInterface = cast[TransformInfoInterface](value)
converter jAsTableMappingInterface*(value: TransformInfoHttpStore): TableMappingInterface = cast[TableMappingInterface](value)
proc newTransformInfoHttpStore*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore
proc newTransformInfoHttpStore*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore
proc newTransformInfoHttpStore*(storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore
proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext)
method getPath*(this: TransformInfoHttpStore): string {.base, discardable.}
method getTemplateFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.}
method getObjectConfigFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.}
method getDataFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.}
method setStoreName*(this: TransformInfoHttpStore, value: string)
method getStoreName*(this: TransformInfoHttpStore): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHttpStore(this: TransformInfoHttpStore) =
    this.logUtilOfTransformInfoHttpStore = LogUtil.getInstance()
    discard

proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttp(this, propertiesHashMap, pageContext, true)
        this.initFieldsTransformInfoHttpStore()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttpStore.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, this.commonStrings.CONSTRUCTOR)

proc newTransformInfoHttpStore*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore =
    result = jnewNamed(TransformInfoHttpStore(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore")
    initTransformInfoHttpStore(result, propertiesHashMap, pageContext)

proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttp(this, databaseHashMap, propertiesHashMap, pageContext)
        this.initFieldsTransformInfoHttpStore()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Database HashMap: ")
            stringBuffer.append(databaseHashMap.toString())
            stringBuffer.append("\nProperties HashMap: ")
            stringBuffer.append(propertiesHashMap.toString())
            this.logUtilOfTransformInfoHttpStore.putF(stringBuffer.toString(), this, "Constructor(HashMap, HashMap , PageContext)")
        this.setStoreName(jCastString(databaseHashMap.get(StoreFrontData.getInstance().NAME)))

proc newTransformInfoHttpStore*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore =
    result = jnewNamed(TransformInfoHttpStore(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore")
    initTransformInfoHttpStore(result, databaseHashMap, propertiesHashMap, pageContext)

proc initTransformInfoHttpStore*(this: TransformInfoHttpStore, storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttp(this, propertiesHashMap, pageContext)
        this.initFieldsTransformInfoHttpStore()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttpStore.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, this.commonStrings.CONSTRUCTOR)
        this.setStoreName(storeFrontInterface.getName())

proc newTransformInfoHttpStore*(storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore =
    result = jnewNamed(TransformInfoHttpStore(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore")
    initTransformInfoHttpStore(result, storeFrontInterface, propertiesHashMap, pageContext)

method getPath*(this: TransformInfoHttpStore): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(this.getStoreName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        return stringBuffer.toString()

method getTemplateFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getTemplateFile())

method getObjectConfigFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getObjectConfigFile())

method getDataFilePath*(this: TransformInfoHttpStore): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getDataFile())

method setStoreName*(this: TransformInfoHttpStore, value: string) =
        jSuperStatement(procCall(TransformInfoHttp(this).setStoreName(value)))

method getStoreName*(this: TransformInfoHttpStore): string {.discardable.} =
        return procCall(TransformInfoHttp(this).getStoreName())

when declared(newTransformInfoHttpStoreHook2):
    newTransformInfoHttpStoreHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp = newTransformInfoHttpStore(propertiesHashMap, pageContext)

when declared(newTransformInfoHttpStoreHook3):
    newTransformInfoHttpStoreHook3 = proc (databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp = newTransformInfoHttpStore(databaseHashMap, propertiesHashMap, pageContext)

when declared(newTransformInfoHttpStoreHook3):
    newTransformInfoHttpStoreHook3 = proc (storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp = newTransformInfoHttpStore(storeFrontInterface, propertiesHashMap, pageContext)

