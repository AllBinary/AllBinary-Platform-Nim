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
import java/lang/System as SystemModule
export SystemModule
import java/lang/Thread as ThreadModule
export ThreadModule
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/File as FileModule
export FileModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import java/io/StringBufferInputStream as StringBufferInputStreamModule
export StringBufferInputStreamModule
import java/util/Objects as ObjectsModule
export ObjectsModule
import java/util/concurrent/Callable as CallableModule
export CallableModule
import java/util/function/Supplier as SupplierModule
export SupplierModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/data/tree/dom/Processor as ProcessorModule
export ProcessorModule
import org/allbinary/data/tree/dom/TemplatesCache as TemplatesCacheModule
export TemplatesCacheModule

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
type
    XslHelper* = ref object of JObject
        processor*: Processor

proc newXslHelper*(): XslHelper
proc initXslHelper*(this: XslHelper)
method getProcessor*(this: XslHelper): Processor {.base, discardable.}
method setProcessor*(this: XslHelper, processor: Processor) {.base.}
method newTransformerFactory*(this: XslHelper): TransformerFactory {.base, discardable.}
proc getInstance*(t: typedesc[XslHelper]): XslHelper {.discardable.}
method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource, streamResult: StreamResult): OutputStream {.base, discardable.}
method translate*(this: XslHelper, resolver: URIResolver, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource, streamResult: StreamResult): OutputStream {.base, discardable.}
method translateTemplate*(this: XslHelper, templates: Templates, xmlStreamSource: StreamSource): string {.base, discardable.}
method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlDocument: Document): string {.base, discardable.}
method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource): string {.base, discardable.}
method translate*(this: XslHelper, resolver: URIResolver, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource): string {.base, discardable.}
method `export`*(this: XslHelper, outputFile: JFile, xsltFilePath: string, xmlDocument: Document) {.base.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule

var XslHelper_instanceValue: XslHelper
var XslHelper_instanceSet = false
var XslHelper_instanceFailed = false
proc instance*(t: typedesc[XslHelper]): XslHelper =
    if not XslHelper_instanceSet:
        XslHelper_instanceSet = true
        try:
            XslHelper_instanceValue = newXslHelper()
        except JException:
            XslHelper_instanceFailed = true
            raise
    elif XslHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class XslHelper")
    XslHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsXslHelper(this: XslHelper) =
    this.processor = Processor.JAXP
    discard

method getProcessor*(this: XslHelper): Processor {.base, discardable.} =
        return this.processor

method setProcessor*(this: XslHelper, processor: Processor) {.base.} =
        this.processor = Objects.requireNonNull(processor)

method newTransformerFactory*(this: XslHelper): TransformerFactory {.base, discardable.} =
        return this.processor.newTransformerFactory()

proc getInstance*(t: typedesc[XslHelper]): XslHelper {.discardable.} =
        return XslHelper.instance

proc initXslHelper*(this: XslHelper) =
        this.initFieldsXslHelper()
        discard

proc newXslHelper*(): XslHelper =
    result = jnewNamed(XslHelper(), "org.allbinary.data.tree.dom.XslHelper")
    initXslHelper(result)

method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource, streamResult: StreamResult): OutputStream {.base, discardable.} =
        try:
            let transformerFactory: TransformerFactory = this.newTransformerFactory()
            let transformer: Transformer = transformerFactory.newTransformer(xsltStreamSource)
            transformer.transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method translate*(this: XslHelper, resolver: URIResolver, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource, streamResult: StreamResult): OutputStream {.base, discardable.} =
        try:
            let tFactory: TransformerFactory = this.newTransformerFactory()
            tFactory.setURIResolver(resolver)
            let transformer: Transformer = tFactory.newTransformer(xsltStreamSource)
            transformer.transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method translateTemplate*(this: XslHelper, templates: Templates, xmlStreamSource: StreamSource): string {.base, discardable.} =
        try:
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            let streamResult: StreamResult = newStreamResult(outputStream)
            templates.newTransformer().transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream().toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlDocument: Document): string {.base, discardable.} =
        try:
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            return this.translate(xsltStreamSource, newStreamSource(newStringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), newStreamResult(outputStream)).toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method translate*(this: XslHelper, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource): string {.base, discardable.} =
        try:
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            return this.translate(xsltStreamSource, xmlStreamSource, newStreamResult(outputStream)).toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method translate*(this: XslHelper, resolver: URIResolver, xsltStreamSource: StreamSource, xmlStreamSource: StreamSource): string {.base, discardable.} =
        try:
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream()
            return this.translate(resolver, xsltStreamSource, xmlStreamSource, newStreamResult(outputStream)).toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method `export`*(this: XslHelper, outputFile: JFile, xsltFilePath: string, xmlDocument: Document) {.base.} =
        try:
            outputFile.createNewFile()
            this.translate(newStreamSource(xsltFilePath), newStreamSource(newStringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), newStreamResult(outputFile))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckXslHelper() {.used.} =
        discard XslHelper.getInstance()
        discard XslHelper.instance


when defined(jClinits):
    proc jclinitXslHelper*() =
        discard XslHelper.instance


