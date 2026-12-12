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
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttp as TransformInfoHttpModule
export TransformInfoHttpModule

type
    TransformInfoHttpSearch* = ref object of TransformInfoHttp

proc newTransformInfoHttpSearch*(searchRequest: SearchRequest): TransformInfoHttpSearch
proc initTransformInfoHttpSearch*(this: TransformInfoHttpSearch, searchRequest: SearchRequest)
method getPath*(this: TransformInfoHttpSearch): string {.base, discardable.}
method getTemplateFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.}
method getObjectConfigFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.}
method getDataFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.}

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


proc initTransformInfoHttpSearch*(this: TransformInfoHttpSearch, searchRequest: SearchRequest) =
        initTransformInfoHttp(this, searchRequest.getPropertiesHashMap(), searchRequest.getPageContext())
        if (not jIsNil(searchRequest.getStoreFront().getName())):
            this.setStoreName(searchRequest.getStoreFront().getName())
            discard
        else:
            this.setStoreName(StringUtil.getInstance().EMPTY_STRING)
        var dataFileName: string = searchRequest.getXslFile()
        this.setTemplateFile(dataFileName)

proc newTransformInfoHttpSearch*(searchRequest: SearchRequest): TransformInfoHttpSearch =
    result = jnewNamed(TransformInfoHttpSearch(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch")
    initTransformInfoHttpSearch(result, searchRequest)

method getPath*(this: TransformInfoHttpSearch): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(this.getStoreName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        return stringBuffer.toString()

method getTemplateFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getTemplateFile())

method getObjectConfigFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getObjectConfigFile())

method getDataFilePath*(this: TransformInfoHttpSearch): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getDataFile())

when declared(newTransformInfoHttpSearchHook1):
    newTransformInfoHttpSearchHook1 = proc (searchRequest: SearchRequest): TransformInfoHttp = newTransformInfoHttpSearch(searchRequest)

