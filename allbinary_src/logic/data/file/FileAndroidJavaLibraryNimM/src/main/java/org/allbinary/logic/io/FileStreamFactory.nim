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
# package org.allbinary.logic.io

{.warning[UnusedImport]: off.}
import allbinary_java
import android/content/Context as ContextModule
export ContextModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule

type
    FileStreamFactory* = ref object of JObject
        context*: JObject

proc newFileStreamFactory*(context: Context): FileStreamFactory
proc initFileStreamFactory*(this: FileStreamFactory, context: Context)
proc getInstance*(t: typedesc[FileStreamFactory]): FileStreamFactory {.discardable.}
method getFileInputStreamInstance*(this: FileStreamFactory, path: string, fileName: string): AbFileInputStream {.base, discardable.}
method getFileOutputStreamInstance*(this: FileStreamFactory, path: string, fileName: string): AbFileOutputStream {.base, discardable.}
method delete*(this: FileStreamFactory, path: string, fileName: string) {.base.}
method getContext*(this: FileStreamFactory): Context {.base, discardable.}

import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var FileStreamFactory_SINGLETONValue: JObject
var FileStreamFactory_SINGLETONSet = false
var FileStreamFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[FileStreamFactory]): JObject =
    if not FileStreamFactory_SINGLETONSet:
        FileStreamFactory_SINGLETONSet = true
        try:
            FileStreamFactory_SINGLETONValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            FileStreamFactory_SINGLETONFailed = true
            raise
    elif FileStreamFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileStreamFactory")
    FileStreamFactory_SINGLETONValue
proc `SINGLETON=`*(t: typedesc[FileStreamFactory], value: JObject) =
    FileStreamFactory_SINGLETONSet = true
    FileStreamFactory_SINGLETONValue = value


# Java field initializers run after the base initializer
proc initFieldsFileStreamFactory(this: FileStreamFactory) =
    
    discard

proc getInstance*(t: typedesc[FileStreamFactory]): FileStreamFactory {.discardable.} =
        if FileStreamFactory.SINGLETON == NullUtil.getInstance().NULL_OBJECT:
            FileStreamFactory.SINGLETON = newFileStreamFactory(ResourceUtil.getInstance().getContext())
        return FileStreamFactory(JObject(FileStreamFactory.SINGLETON))

proc initFileStreamFactory*(this: FileStreamFactory, context: Context) =
        this.initFieldsFileStreamFactory()
        this.context = context

proc newFileStreamFactory*(context: Context): FileStreamFactory =
    result = jnewNamed(FileStreamFactory(), "org.allbinary.logic.io.FileStreamFactory")
    initFileStreamFactory(result, context)

method getFileInputStreamInstance*(this: FileStreamFactory, path: string, fileName: string): AbFileInputStream {.base, discardable.} =
        return newAbFileInputStream(this.getContext().openFileInput(fileName))

method getFileOutputStreamInstance*(this: FileStreamFactory, path: string, fileName: string): AbFileOutputStream {.base, discardable.} =
        let context: Context = this.getContext()
        context.deleteFile(fileName)
        return newAbFileOutputStream(context.openFileOutput(fileName, 0))

method delete*(this: FileStreamFactory, path: string, fileName: string) {.base.} =
        this.getContext().deleteFile(fileName)

method getContext*(this: FileStreamFactory): Context {.base, discardable.} =
        return Context(JObject(this.context))

when defined(jStaticCheck):
    proc jStaticCheckFileStreamFactory() {.used.} =
        discard FileStreamFactory.getInstance()
        discard FileStreamFactory.SINGLETON


when defined(jClinits):
    proc jclinitFileStreamFactory*() =
        discard FileStreamFactory.SINGLETON


