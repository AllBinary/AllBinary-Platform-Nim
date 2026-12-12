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
# package org.allbinary.data.tree.dom.document

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/lang/ClassLoader as ClassLoaderModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/StringBufferInputStream as StringBufferInputStreamModule
export StringBufferInputStreamModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    DomDocumentHelper* = ref object of JObject

proc newDomDocumentHelper*(): DomDocumentHelper
proc initDomDocumentHelper*(this: DomDocumentHelper)
proc init*(t: typedesc[DomDocumentHelper])
proc create*(t: typedesc[DomDocumentHelper]): Document {.discardable.}
proc create*(t: typedesc[DomDocumentHelper], inputStream: InputStream): Document {.discardable.}
proc create*(t: typedesc[DomDocumentHelper], xmlString: string): Document {.discardable.}

import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule


proc initDomDocumentHelper*(this: DomDocumentHelper) =
        discard
        discard

proc newDomDocumentHelper*(): DomDocumentHelper =
    result = jnewNamed(DomDocumentHelper(), "org.allbinary.data.tree.dom.document.DomDocumentHelper")
    initDomDocumentHelper(result)

proc init*(t: typedesc[DomDocumentHelper]) =
        let commonPhoneStrings: CommonPhoneStrings = CommonPhoneStrings.getInstance()
        System.setProperty("jdk.xml.maxElementDepth", commonPhoneStrings.ZERO)
        System.setProperty("jdk.xml.xpathExprOpLimit", commonPhoneStrings.ZERO)
        System.setProperty("jdk.xml.xpathTotalOpLimit", commonPhoneStrings.ZERO)
        let LIMIT: string = "500000"
        System.setProperty("jdk.xml.maxGeneralEntitySizeLimit", LIMIT)
        System.setProperty("jdk.xml.totalEntitySizeLimit", LIMIT)

proc create*(t: typedesc[DomDocumentHelper]): Document {.discardable.} =
        try:
            var factory: DocumentBuilderFactory = DocumentBuilderFactory.newInstance()
            var builder: DocumentBuilder = factory.newDocumentBuilder()
            var document: Document = builder.newDocument()
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return nil

proc create*(t: typedesc[DomDocumentHelper], inputStream: InputStream): Document {.discardable.} =
        try:
            var factory: DocumentBuilderFactory = DocumentBuilderFactory.newInstance()
            var builder: DocumentBuilder = factory.newDocumentBuilder()
            var document: Document = builder.parse(inputStream)
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc create*(t: typedesc[DomDocumentHelper], xmlString: string): Document {.discardable.} =
        try:
            var factory: DocumentBuilderFactory = DocumentBuilderFactory.newInstance()
            var builder: DocumentBuilder = factory.newDocumentBuilder()
            var document: Document = builder.parse(newStringBufferInputStream(xmlString))
            return document
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckDomDocumentHelper() {.used.} =
        DomDocumentHelper.init()
        discard DomDocumentHelper.create()
        discard DomDocumentHelper.create(default(InputStream))
        discard DomDocumentHelper.create(default(string))


