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
import java/io/StringBufferInputStream as StringBufferInputStreamModule
export StringBufferInputStreamModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    SimpleTransform* = ref object of JObject
        xsltFilePath*: AbPath
        dataFilePath*: AbPath

proc newSimpleTransform*(xsltFilePath: AbPath, dataFilePath: AbPath): SimpleTransform
proc initSimpleTransform*(this: SimpleTransform, xsltFilePath: AbPath, dataFilePath: AbPath)
method transform*(this: SimpleTransform): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/io/AbFileLocalInputStream as AbFileLocalInputStreamModule
export AbFileLocalInputStreamModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule


# Java field initializers run after the base initializer
proc initFieldsSimpleTransform(this: SimpleTransform) =
    
    
    discard

proc initSimpleTransform*(this: SimpleTransform, xsltFilePath: AbPath, dataFilePath: AbPath) =
        this.initFieldsSimpleTransform()
        this.xsltFilePath = xsltFilePath
        this.dataFilePath = dataFilePath

proc newSimpleTransform*(xsltFilePath: AbPath, dataFilePath: AbPath): SimpleTransform =
    result = jnewNamed(SimpleTransform(), "org.allbinary.data.tree.dom.SimpleTransform")
    initSimpleTransform(result, xsltFilePath, dataFilePath)

method transform*(this: SimpleTransform): string {.base, discardable.} =
        let inputStream: AbFileLocalInputStream = newAbFileLocalInputStream(AbFile.createAbFileFromAbPath(this.xsltFilePath))
        let document: Document = DomDocumentHelper.create(newAbFileLocalInputStream(AbFile.createAbFileFromAbPath(this.dataFilePath)))
        let jresult: string = XslHelper.getInstance().translate(newStreamSource(inputStream), newStreamSource(newStringBufferInputStream(XmlDocumentHelper.toString(document))))
        return jresult

