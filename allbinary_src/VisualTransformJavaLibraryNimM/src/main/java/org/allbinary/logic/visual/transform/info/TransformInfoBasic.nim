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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/AbContext as AbContextModule
export AbContextModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule

#Hack class should not exist
type
    TransformInfoBasic* = ref object of AbContext
        storeFrontInterface*: StoreFrontInterface

converter jAsTransformInfoHttpInterface*(value: TransformInfoBasic): TransformInfoHttpInterface = cast[TransformInfoHttpInterface](value)
converter jAsTransformInfoInterface*(value: TransformInfoBasic): TransformInfoInterface = cast[TransformInfoInterface](value)
converter jAsTableMappingInterface*(value: TransformInfoBasic): TableMappingInterface = cast[TableMappingInterface](value)
proc newTransformInfoBasic*(storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoBasic
proc initTransformInfoBasic*(this: TransformInfoBasic, storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext)
method getStoreName*(this: TransformInfoBasic): string {.base, discardable.}
method log*(this: TransformInfoBasic): string {.base, discardable.}
method override*(this: TransformInfoBasic, hashMap: HashMap) {.base.}
method getName*(this: TransformInfoBasic): string {.base, discardable.}
method getObjectFile*(this: TransformInfoBasic): string {.base, discardable.}
method getObject*(this: TransformInfoBasic): JObject {.base, discardable.}
method getObjectConfigInterface*(this: TransformInfoBasic): TransformInfoObjectConfigInterface {.base, discardable.}
method setObjectConfigInterface*(this: TransformInfoBasic, transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface) {.base.}
method getTemplateFilePath*(this: TransformInfoBasic): AbPath {.base, discardable.}
method getTemplateFile*(this: TransformInfoBasic): string {.base, discardable.}
method getTemplate*(this: TransformInfoBasic): string {.base, discardable.}
method getDataFilePath*(this: TransformInfoBasic): AbPath {.base, discardable.}
method getDataFile*(this: TransformInfoBasic): string {.base, discardable.}
method getDataDocument*(this: TransformInfoBasic): Document {.base, discardable.}
method setName*(this: TransformInfoBasic, value: string) {.base.}
method setStoreName*(this: TransformInfoBasic, value: string) {.base.}
method setObjectFile*(this: TransformInfoBasic, value: string) {.base.}
method setObject*(this: TransformInfoBasic, anyType: JObject) {.base.}
method setObjectConfigFile*(this: TransformInfoBasic, value: string) {.base.}
method setTemplateFile*(this: TransformInfoBasic, value: string) {.base.}
method setTemplate*(this: TransformInfoBasic, value: string) {.base.}
method setDataFile*(this: TransformInfoBasic, value: string) {.base.}
method setData*(this: TransformInfoBasic, value: string) {.base.}
method setChild*(this: TransformInfoBasic) {.base.}
method isChild*(this: TransformInfoBasic): bool {.base, discardable.}
method getImportUriPath*(this: TransformInfoBasic): string {.base, discardable.}
method setImportUriPath*(this: TransformInfoBasic, importUriPath: string) {.base.}
method getKey*(this: TransformInfoBasic): JObject {.base, discardable.}
method toVector*(this: TransformInfoBasic): BasicArrayList {.base, discardable.}
method toHashMap*(this: TransformInfoBasic): HashMap {.base, discardable.}
method getWeblisketSession*(this: TransformInfoBasic): WeblisketSessionInterface {.discardable.}
method getPageContext*(this: TransformInfoBasic): PageContext {.discardable.}
method getPropertiesHashMap*(this: TransformInfoBasic): HashMap {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTransformInfoBasic(this: TransformInfoBasic) =
    
    discard

proc initTransformInfoBasic*(this: TransformInfoBasic, storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext) =
        initAbContext(this, propertiesHashMap, pageContext)
        this.initFieldsTransformInfoBasic()
        this.storeFrontInterface = storeFrontInterface

proc newTransformInfoBasic*(storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoBasic =
    result = jnewNamed(TransformInfoBasic(), "org.allbinary.logic.visual.transform.info.TransformInfoBasic")
    initTransformInfoBasic(result, storeFrontInterface, propertiesHashMap, pageContext)

method getStoreName*(this: TransformInfoBasic): string {.base, discardable.} =
        return this.storeFrontInterface.getName()

method log*(this: TransformInfoBasic): string {.base, discardable.} =
        return this.commonStrings.NOT_IMPLEMENTED

method override*(this: TransformInfoBasic, hashMap: HashMap) {.base.} =
        discard

method getName*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method getObjectFile*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method getObject*(this: TransformInfoBasic): JObject {.base, discardable.} =
        return nil

method getObjectConfigInterface*(this: TransformInfoBasic): TransformInfoObjectConfigInterface {.base, discardable.} =
        return nil

method setObjectConfigInterface*(this: TransformInfoBasic, transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface) {.base.} =
        discard

method getTemplateFilePath*(this: TransformInfoBasic): AbPath {.base, discardable.} =
        return nil

method getTemplateFile*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method getTemplate*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method getDataFilePath*(this: TransformInfoBasic): AbPath {.base, discardable.} =
        return nil

method getDataFile*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method getDataDocument*(this: TransformInfoBasic): Document {.base, discardable.} =
        raise newJException("Exception", this.commonStrings.NOT_IMPLEMENTED)

method setName*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setStoreName*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setObjectFile*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setObject*(this: TransformInfoBasic, anyType: JObject) {.base.} =
        discard

method setObjectConfigFile*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setTemplateFile*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setTemplate*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setDataFile*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setData*(this: TransformInfoBasic, value: string) {.base.} =
        discard

method setChild*(this: TransformInfoBasic) {.base.} =
        discard

method isChild*(this: TransformInfoBasic): bool {.base, discardable.} =
        return true

method getImportUriPath*(this: TransformInfoBasic): string {.base, discardable.} =
        return ""

method setImportUriPath*(this: TransformInfoBasic, importUriPath: string) {.base.} =
        discard

method getKey*(this: TransformInfoBasic): JObject {.base, discardable.} =
        return nil

method toVector*(this: TransformInfoBasic): BasicArrayList {.base, discardable.} =
        return nil

method toHashMap*(this: TransformInfoBasic): HashMap {.base, discardable.} =
        return nil

method getWeblisketSession*(this: TransformInfoBasic): WeblisketSessionInterface {.discardable.} =
        return procCall(AbContext(this).getWeblisketSession())

method getPageContext*(this: TransformInfoBasic): PageContext {.discardable.} =
        return procCall(AbContext(this).getPageContext())

method getPropertiesHashMap*(this: TransformInfoBasic): HashMap {.discardable.} =
        return procCall(AbContext(this).getPropertiesHashMap())

when declared(newTransformInfoBasicHook3):
    newTransformInfoBasicHook3 = proc (storeFrontInterface: StoreFrontInterface, propertiesHashMap: HashMap, pageContext: PageContext): AbContext = newTransformInfoBasic(storeFrontInterface, propertiesHashMap, pageContext)

