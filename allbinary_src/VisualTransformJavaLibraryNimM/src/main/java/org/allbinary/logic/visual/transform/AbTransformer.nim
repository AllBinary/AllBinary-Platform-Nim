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
# package org.allbinary.logic.visual.transform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/StringBufferInputStream as StringBufferInputStreamModule
export StringBufferInputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/visual/transform/BasicTransformerInterface as BasicTransformerInterfaceModule
export BasicTransformerInterfaceModule

type
    AbTransformer* = ref object of BasicTransformerInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        transformInfoInterface*: TransformInfoInterface
        inputStream*: InputStream
        uriResolver*: URIResolver

proc newAbTransformer*(transformInfoInterface: TransformInfoInterface): AbTransformer
proc initAbTransformer*(this: AbTransformer, transformInfoInterface: TransformInfoInterface)
method getTransformInfoInterface*(this: AbTransformer): TransformInfoInterface {.discardable.}
method setInputStream*(this: AbTransformer, inputStream: InputStream)
method setURIResolver*(this: AbTransformer, uriResolver: URIResolver)
method getInputStream*(this: AbTransformer): InputStream {.discardable.}
method getURIResolver*(this: AbTransformer): URIResolver {.discardable.}
method getStreamSource*(this: AbTransformer): StreamSource {.discardable.}
method translate*(this: AbTransformer, xmlDocumentStr: string): string {.discardable.}

import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGenerator as TransformInfoObjectConfigGeneratorModule
export TransformInfoObjectConfigGeneratorModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactory as TransformInfoObjectConfigGeneratorFactoryModule
export TransformInfoObjectConfigGeneratorFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbTransformer(this: AbTransformer) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    discard

proc initAbTransformer*(this: AbTransformer, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsAbTransformer()
        this.transformInfoInterface = transformInfoInterface

proc newAbTransformer*(transformInfoInterface: TransformInfoInterface): AbTransformer =
    result = jnewNamed(AbTransformer(), "org.allbinary.logic.visual.transform.AbTransformer")
    initAbTransformer(result, transformInfoInterface)

method getTransformInfoInterface*(this: AbTransformer): TransformInfoInterface {.discardable.} =
        return this.transformInfoInterface

method setInputStream*(this: AbTransformer, inputStream: InputStream) =
        this.inputStream = inputStream

method setURIResolver*(this: AbTransformer, uriResolver: URIResolver) =
        this.uriResolver = uriResolver

method getInputStream*(this: AbTransformer): InputStream {.discardable.} =
        return this.inputStream

method getURIResolver*(this: AbTransformer): URIResolver {.discardable.} =
        return this.uriResolver

method getStreamSource*(this: AbTransformer): StreamSource {.discardable.} =
        return newStreamSource(this.getInputStream())

method translate*(this: AbTransformer, xmlDocumentStr: string): string {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING):
                this.logUtil.putF(jstr("xml: \n") & jstr(xmlDocumentStr), this, "translate(String xmlDocumentStr)")
            if (jIsNil(this.getURIResolver())):
                raise newJException("Exception", "No URIResolver")
            var jresult: string = XslHelper.getInstance().translate(this.getURIResolver(), newStreamSource(this.getInputStream()), newStreamSource(newStringBufferInputStream(xmlDocumentStr)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGING):
                this.logUtil.putF(jstr("translated xml: ") & jstr(jresult), this, "translate(String xmlDocumentStr)")
            var transformInfoObjectConfigGeneratorInterface: TransformInfoObjectConfigGenerator = TransformInfoObjectConfigGeneratorFactory.getInstance().getInstance(this.getTransformInfoInterface())
            return transformInfoObjectConfigGeneratorInterface.process(jresult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(this.transformInfoInterface.log(), this, "translate(document)", e)
            raise e

