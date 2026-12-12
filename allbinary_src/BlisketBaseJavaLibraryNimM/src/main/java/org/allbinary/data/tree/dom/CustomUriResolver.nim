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
import org/allbinary/data/tree/dom/BasicUriResolver as BasicUriResolverModule
export BasicUriResolverModule

type
    CustomUriResolver* = ref object of URIResolver
        logUtil*: LogUtil
        uriResolverStrings*: URIResolverStrings
        path*: string
        basicURIResolver*: BasicUriResolver

proc newCustomUriResolver*(path: string, basicURIResolver: BasicUriResolver): CustomUriResolver
proc initCustomUriResolver*(this: CustomUriResolver, path: string, basicURIResolver: BasicUriResolver)
method resolve*(this: CustomUriResolver, href: string, base: string): Source {.discardable.}
method toString*(this: CustomUriResolver): string {.discardable.}

import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbFilePath as AbFilePathModule
export AbFilePathModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData as TransformInfoTemplateDataModule
export TransformInfoTemplateDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomUriResolver(this: CustomUriResolver) =
    this.logUtil = LogUtil.getInstance()
    this.uriResolverStrings = URIResolverStrings.getInstance()
    
    
    discard

proc initCustomUriResolver*(this: CustomUriResolver, path: string, basicURIResolver: BasicUriResolver) =
        this.initFieldsCustomUriResolver()
        this.path = path
        this.basicURIResolver = basicURIResolver

proc newCustomUriResolver*(path: string, basicURIResolver: BasicUriResolver): CustomUriResolver =
    result = jnewNamed(CustomUriResolver(), "org.allbinary.data.tree.dom.CustomUriResolver")
    initCustomUriResolver(result, path, basicURIResolver)

method resolve*(this: CustomUriResolver, href: string, base: string): Source {.discardable.} =
        try:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.path)
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            stringBuffer.append(href)
            let fileAbPath: AbPath = AbPath(JObject(newAbFilePath(stringBuffer.toString())))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING):
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(this.uriResolverStrings.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(this.uriResolverStrings.BASE)
                stringBuffer.append(base)
                stringBuffer.append(this.uriResolverStrings.NEW_PATH)
                stringBuffer.append(fileAbPath.toString())
                stringBuffer.append(this.uriResolverStrings.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
                stringBuffer.append(this.uriResolverStrings.URL_GLOBAL)
                stringBuffer.append(this.uriResolverStrings.REQUIRED_EXTENSION)
                stringBuffer.append(this.basicURIResolver.getExtension())
            return newStreamSource(newCryptFileReader(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION).getInputStream(fileAbPath))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "TransformerException"):
                let e = jexception
                raise e
            else:
                let e = jexception
                raise newTransformerException(e)

method toString*(this: CustomUriResolver): string {.discardable.} =
        return this.path

