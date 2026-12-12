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
import java/lang/ClassLoader as ClassLoaderModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    DomDocumentFileHelper* = ref object of JObject

proc newDomDocumentFileHelper*(): DomDocumentFileHelper
proc initDomDocumentFileHelper*(this: DomDocumentFileHelper)
proc createDocument*(t: typedesc[DomDocumentFileHelper], xmlFile: AbFile): Document {.discardable.}
proc save*(t: typedesc[DomDocumentFileHelper], file: AbFile, document: Document)

import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule


proc initDomDocumentFileHelper*(this: DomDocumentFileHelper) =
        discard
        discard

proc newDomDocumentFileHelper*(): DomDocumentFileHelper =
    result = jnewNamed(DomDocumentFileHelper(), "org.allbinary.data.tree.dom.document.DomDocumentFileHelper")
    initDomDocumentFileHelper(result)

proc createDocument*(t: typedesc[DomDocumentFileHelper], xmlFile: AbFile): Document {.discardable.} =
        try:
            return DomDocumentHelper.create(AbFileInputStream.createFromAbFile(xmlFile))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

proc save*(t: typedesc[DomDocumentFileHelper], file: AbFile, document: Document) =
        var dataOutputStream: AbDataOutputStream = nil
        try:
            var copyTransformerFactory: TransformerFactory = TransformerFactory.newInstance()
            var copyTransformer: Transformer = copyTransformerFactory.newTransformer()
            var domSource: DOMSource = newDOMSource(document)
            if file.isFile():
                file.delete()
            file.createNewFile()
            dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file)
            var streamResult: StreamResult = newStreamResult(dataOutputStream)
            copyTransformer.transform(domSource, streamResult)
            dataOutputStream.flush()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e
        finally:
            StreamUtil.getInstance().close(dataOutputStream)

when defined(jStaticCheck):
    proc jStaticCheckDomDocumentFileHelper() {.used.} =
        discard DomDocumentFileHelper.createDocument(default(AbFile))
        DomDocumentFileHelper.save(default(AbFile), default(Document))


