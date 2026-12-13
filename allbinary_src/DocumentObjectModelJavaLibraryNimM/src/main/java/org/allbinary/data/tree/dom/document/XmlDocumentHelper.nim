#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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
import java/lang/ClassLoader as ClassLoaderModule
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/StringReader as StringReaderModule
export StringReaderModule
import java/io/StringWriter as StringWriterModule
export StringWriterModule
import java/io/Writer as WriterModule
export WriterModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    XmlDocumentHelper* = ref object of JObject
        logUtil*: LogUtil
        INDENT_NUMBER*: string
        indent*: int32
        ignoreDeclaration*: bool

proc newXmlDocumentHelper*(): XmlDocumentHelper
proc initXmlDocumentHelper*(this: XmlDocumentHelper)
proc getInstance*(t: typedesc[XmlDocumentHelper]): XmlDocumentHelper {.discardable.}
method init*(this: XmlDocumentHelper, indent: int32, ignoreDeclaration: bool) {.base.}
method createTransformer*(this: XmlDocumentHelper, indent: int32, ignoreDeclaration: bool): Transformer {.base, discardable.}
method createTransformer*(this: XmlDocumentHelper): Transformer {.base, discardable.}
method format*(this: XmlDocumentHelper, xmlString: string): string {.base, discardable.}
method formatWithTransformer*(this: XmlDocumentHelper, xmlString: string, transformer: Transformer): string {.base, discardable.}
proc toString*(t: typedesc[XmlDocumentHelper], document: Document): string {.discardable.}

import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/java/characters/CharacterSetData as CharacterSetDataModule
export CharacterSetDataModule
import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule
import org/xml/sax/InputSource as InputSourceModule
export InputSourceModule

var XmlDocumentHelper_instanceValue: XmlDocumentHelper
var XmlDocumentHelper_instanceSet = false
var XmlDocumentHelper_instanceFailed = false
proc instance*(t: typedesc[XmlDocumentHelper]): XmlDocumentHelper =
    if not XmlDocumentHelper_instanceSet:
        XmlDocumentHelper_instanceSet = true
        try:
            XmlDocumentHelper_instanceValue = newXmlDocumentHelper()
        except JException:
            XmlDocumentHelper_instanceFailed = true
            raise
    elif XmlDocumentHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XmlDocumentHelper")
    XmlDocumentHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsXmlDocumentHelper(this: XmlDocumentHelper) =
    this.logUtil = LogUtil.getInstance()
    this.INDENT_NUMBER = "indent-number"
    this.indent = 0
    this.ignoreDeclaration = false
    discard

proc getInstance*(t: typedesc[XmlDocumentHelper]): XmlDocumentHelper {.discardable.} =
        return XmlDocumentHelper.instance

proc initXmlDocumentHelper*(this: XmlDocumentHelper) =
        this.initFieldsXmlDocumentHelper()
        this.init(4, true)

proc newXmlDocumentHelper*(): XmlDocumentHelper =
    result = jnewNamed(XmlDocumentHelper(), "org.allbinary.data.tree.dom.document.XmlDocumentHelper")
    initXmlDocumentHelper(result)

method init*(this: XmlDocumentHelper, indent: int32, ignoreDeclaration: bool) {.base.} =
        this.indent = indent
        this.ignoreDeclaration = ignoreDeclaration

method createTransformer*(this: XmlDocumentHelper, indent: int32, ignoreDeclaration: bool): Transformer {.base, discardable.} =
        let booleanFactory: BooleanFactory = BooleanFactory.getInstance()
        let transformerFactory: TransformerFactory = XslHelper.getInstance().newTransformerFactory()
        try:
            transformerFactory.setAttribute(this.INDENT_NUMBER, indent)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IllegalArgumentException"):
                let e = jexception
                discard
            else:
                raise jcaught
        let transformer: Transformer = transformerFactory.newTransformer()
        transformer.setOutputProperty(OutputKeys.ENCODING, CharacterSetData.getInstance().UTF_8)
        transformer.setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, (if ignoreDeclaration: booleanFactory.YES else: booleanFactory.NO))
        transformer.setOutputProperty(OutputKeys.INDENT, booleanFactory.YES)
        return transformer

method createTransformer*(this: XmlDocumentHelper): Transformer {.base, discardable.} =
        var currentIndent: int32 = 0
        var currentIgnoreDeclaration: bool = false
        block:
            currentIndent = this.indent
            currentIgnoreDeclaration = this.ignoreDeclaration
        return this.createTransformer(currentIndent, currentIgnoreDeclaration)

method format*(this: XmlDocumentHelper, xmlString: string): string {.base, discardable.} =
        return this.formatWithTransformer(xmlString, this.createTransformer())

method formatWithTransformer*(this: XmlDocumentHelper, xmlString: string, transformer: Transformer): string {.base, discardable.} =
        let src: InputSource = newInputSource(newStringReader(xmlString))
        let document: Document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(src)
        let `out`: Writer = newStringWriter()
        transformer.transform(newDOMSource(document), newStreamResult(`out`))
        return `out`.toString()

proc toString*(t: typedesc[XmlDocumentHelper], document: Document): string {.discardable.} =
        try:
            let domSource: DOMSource = newDOMSource(document)
            let byteArrayOutputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            let streamResult: StreamResult = newStreamResult(byteArrayOutputStream)
            let copyTransformerFactory: TransformerFactory = XslHelper.getInstance().newTransformerFactory()
            let copyTransformer: Transformer = copyTransformerFactory.newTransformer()
            copyTransformer.transform(domSource, streamResult)
            return byteArrayOutputStream.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckXmlDocumentHelper() {.used.} =
        discard XmlDocumentHelper.getInstance()
        discard XmlDocumentHelper.toString(default(Document))
        discard XmlDocumentHelper.instance


when defined(jClinits):
    proc jclinitXmlDocumentHelper*() =
        discard XmlDocumentHelper.instance


