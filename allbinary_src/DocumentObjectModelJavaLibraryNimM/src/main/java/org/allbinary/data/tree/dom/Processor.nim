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
import java/util/function/Supplier as SupplierModule
export SupplierModule

type
    Processor* = ref object of JObject
        name*: string
        factory*: Supplier

proc newProcessor*(name: string, factory: Supplier): Processor
proc initProcessor*(this: Processor, name: string, factory: Supplier)
proc named*(t: typedesc[Processor], name: string, factoryClass: string): Processor {.discardable.}
proc loadFactory*(t: typedesc[Processor], factoryClass: string): TransformerFactory {.discardable.}
proc newQuiXsltFactory*(t: typedesc[Processor]): TransformerFactory {.discardable.}
method newTransformerFactory*(this: Processor): TransformerFactory {.base, discardable.}
method toString*(this: Processor): string {.discardable.}

var Processor_QUIXSLT_FACTORY_PROPERTYValue: string
var Processor_QUIXSLT_FACTORY_PROPERTYSet = false
var Processor_QUIXSLT_FACTORY_PROPERTYFailed = false
proc QUIXSLT_FACTORY_PROPERTY*(t: typedesc[Processor]): string =
    if not Processor_QUIXSLT_FACTORY_PROPERTYSet:
        Processor_QUIXSLT_FACTORY_PROPERTYSet = true
        try:
            Processor_QUIXSLT_FACTORY_PROPERTYValue = "allbinary.xslt.quixslt.factory"
        except JException:
            Processor_QUIXSLT_FACTORY_PROPERTYFailed = true
            raise
    elif Processor_QUIXSLT_FACTORY_PROPERTYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_QUIXSLT_FACTORY_PROPERTYValue


var Processor_GAEValue: Processor
var Processor_GAESet = false
var Processor_GAEFailed = false
proc GAE*(t: typedesc[Processor]): Processor =
    if not Processor_GAESet:
        Processor_GAESet = true
        try:
            Processor_GAEValue = Processor.named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl")
        except JException:
            Processor_GAEFailed = true
            raise
    elif Processor_GAEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_GAEValue

var Processor_JAXPValue: Processor
var Processor_JAXPSet = false
var Processor_JAXPFailed = false
proc JAXP*(t: typedesc[Processor]): Processor =
    if not Processor_JAXPSet:
        Processor_JAXPSet = true
        try:
            Processor_JAXPValue = newProcessor("JAXP", #[ Otherwise - expression - MethodReferenceExpr ]#)
        except JException:
            Processor_JAXPFailed = true
            raise
    elif Processor_JAXPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_JAXPValue

var Processor_JDK_XSLTCValue: Processor
var Processor_JDK_XSLTCSet = false
var Processor_JDK_XSLTCFailed = false
proc JDK_XSLTC*(t: typedesc[Processor]): Processor =
    if not Processor_JDK_XSLTCSet:
        Processor_JDK_XSLTCSet = true
        try:
            Processor_JDK_XSLTCValue = Processor.named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")
        except JException:
            Processor_JDK_XSLTCFailed = true
            raise
    elif Processor_JDK_XSLTCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_JDK_XSLTCValue

var Processor_SAXONValue: Processor
var Processor_SAXONSet = false
var Processor_SAXONFailed = false
proc SAXON*(t: typedesc[Processor]): Processor =
    if not Processor_SAXONSet:
        Processor_SAXONSet = true
        try:
            Processor_SAXONValue = Processor.named("SAXON", "net.sf.saxon.TransformerFactoryImpl")
        except JException:
            Processor_SAXONFailed = true
            raise
    elif Processor_SAXONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_SAXONValue

var Processor_XALANValue: Processor
var Processor_XALANSet = false
var Processor_XALANFailed = false
proc XALAN*(t: typedesc[Processor]): Processor =
    if not Processor_XALANSet:
        Processor_XALANSet = true
        try:
            Processor_XALANValue = Processor.named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")
        except JException:
            Processor_XALANFailed = true
            raise
    elif Processor_XALANFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_XALANValue

var Processor_QUIXSLTValue: Processor
var Processor_QUIXSLTSet = false
var Processor_QUIXSLTFailed = false
proc QUIXSLT*(t: typedesc[Processor]): Processor =
    if not Processor_QUIXSLTSet:
        Processor_QUIXSLTSet = true
        try:
            Processor_QUIXSLTValue = newProcessor("QUIXSLT", #[ Otherwise - expression - MethodReferenceExpr ]#)
        except JException:
            Processor_QUIXSLTFailed = true
            raise
    elif Processor_QUIXSLTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Processor")
    Processor_QUIXSLTValue


# Java field initializers run after the base initializer
proc initFieldsProcessor(this: Processor) =
    
    
    discard

proc initProcessor*(this: Processor, name: string, factory: Supplier) =
        this.initFieldsProcessor()
        this.name = name
        this.factory = factory

proc newProcessor*(name: string, factory: Supplier): Processor =
    result = jnewNamed(Processor(), "org.allbinary.data.tree.dom.Processor")
    initProcessor(result, name, factory)

proc named*(t: typedesc[Processor], name: string, factoryClass: string): Processor {.discardable.} =
        return newProcessor(name, #[ Otherwise - expression - LambdaExpr ]#)

proc loadFactory*(t: typedesc[Processor], factoryClass: string): TransformerFactory {.discardable.} =
        return TransformerFactory.newInstance(factoryClass, JThread.currentThread().getContextClassLoader())

proc newQuiXsltFactory*(t: typedesc[Processor]): TransformerFactory {.discardable.} =
        let factoryClass: string = System.getProperty(Processor.QUIXSLT_FACTORY_PROPERTY, "").trim()
        if (factoryClass.len == 0):
            raise newTransformerFactoryConfigurationError(jstr(jstr("QuiXSLT requires a JAXP adapter on the classpath. Set ") & jstr(Processor.QUIXSLT_FACTORY_PROPERTY)) & jstr(" to its TransformerFactory class name."))
        return Processor.loadFactory(factoryClass)

method newTransformerFactory*(this: Processor): TransformerFactory {.base, discardable.} =
        return this.factory.get()

method toString*(this: Processor): string {.discardable.} =
        return this.name

when defined(jStaticCheck):
    proc jStaticCheckProcessor() {.used.} =
        discard Processor.named(default(string), default(string))
        discard Processor.loadFactory(default(string))
        discard Processor.newQuiXsltFactory()
        discard Processor.GAE
        discard Processor.JAXP
        discard Processor.JDK_XSLTC
        discard Processor.SAXON
        discard Processor.XALAN
        discard Processor.QUIXSLT


when defined(jClinits):
    proc jclinitProcessor*() =
        discard Processor.GAE
        discard Processor.JAXP
        discard Processor.JDK_XSLTC
        discard Processor.SAXON
        discard Processor.XALAN
        discard Processor.QUIXSLT


