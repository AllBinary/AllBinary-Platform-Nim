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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tree/dom/URIResolverStrings as URIResolverStringsModule
export URIResolverStringsModule

type
    BasicUriResolver* = ref object of URIResolver
        logUtil*: LogUtil
        uriResolverStrings*: URIResolverStrings
        extension*: string

proc newBasicUriResolver*(extension: string): BasicUriResolver
proc initBasicUriResolver*(this: BasicUriResolver, extension: string)
method getExtension*(this: BasicUriResolver): string {.discardable.}
method resolve*(this: BasicUriResolver, href: string, base: string): Source {.discardable.}
method toString*(this: BasicUriResolver): string {.discardable.}

import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbFilePath as AbFilePathModule
export AbFilePathModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData as TransformInfoTemplateDataModule
export TransformInfoTemplateDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicUriResolver(this: BasicUriResolver) =
    this.logUtil = LogUtil.getInstance()
    this.uriResolverStrings = URIResolverStrings.getInstance()
    
    discard

proc initBasicUriResolver*(this: BasicUriResolver, extension: string) =
        this.initFieldsBasicUriResolver()
        this.extension = extension

proc newBasicUriResolver*(extension: string): BasicUriResolver =
    result = jnewNamed(BasicUriResolver(), "org.allbinary.data.tree.dom.BasicUriResolver")
    initBasicUriResolver(result, extension)

method getExtension*(this: BasicUriResolver): string {.discardable.} =
        return this.extension

method resolve*(this: BasicUriResolver, href: string, base: string): Source {.discardable.} =
        try:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
            stringBuffer.append(href)
            let abPath: AbPath = AbPath(JObject(newAbFilePath(stringBuffer.toString())))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.uriResolverStrings.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(this.uriResolverStrings.BASE)
                stringBuffer.append(base)
                stringBuffer.append(this.uriResolverStrings.NEW_PATH)
                stringBuffer.append(abPath.toString())
                stringBuffer.append(this.uriResolverStrings.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
                stringBuffer.append(this.uriResolverStrings.URL_GLOBAL)
                stringBuffer.append(this.uriResolverStrings.REQUIRED_EXTENSION)
                stringBuffer.append(this.extension)
                this.logUtil.putF(stringBuffer.toString(), this, this.uriResolverStrings.RESOLVE)
            return newStreamSource(newCryptFileReader(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION).getInputStream(abPath))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "TransformerException"):
                let e = jexception
                raise e
            else:
                let e = jexception
                raise newTransformerException(e)

method toString*(this: BasicUriResolver): string {.discardable.} =
        try:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
            stringBuffer.append(this.uriResolverStrings.IMPORT_URL)
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return "BasicUriResolver - Does not work without webapp path should be changed"

