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
# package org.allbinary.logic.io.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/FileNotFoundException as FileNotFoundExceptionModule
export FileNotFoundExceptionModule
import android/content/Context as ContextModule
export ContextModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    FileFactory* = ref object of JObject
        context*: Context

proc newFileFactory*(context: Context): FileFactory
proc initFileFactory*(this: FileFactory, context: Context)
proc getInstance*(t: typedesc[FileFactory]): FileFactory {.discardable.}
method isFile*(this: FileFactory, path: string): bool {.base, discardable.}
method getContext*(this: FileFactory): Context {.base, discardable.}
method getFile*(this: FileFactory, filePath: string): AbFile {.base, discardable.}
method getInstance*(this: FileFactory, file: AbFile, childFilePath: string): AbFile {.base, discardable.}

import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule

var FileFactory_SINGLETONValue: FileFactory
var FileFactory_SINGLETONSet = false
var FileFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[FileFactory]): FileFactory =
    if not FileFactory_SINGLETONSet:
        FileFactory_SINGLETONSet = true
        try:
            FileFactory_SINGLETONValue = newFileFactory(ResourceUtil.getInstance().getContext())
        except JException:
            FileFactory_SINGLETONFailed = true
            raise
    elif FileFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileFactory")
    FileFactory_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsFileFactory(this: FileFactory) =
    
    discard

proc initFileFactory*(this: FileFactory, context: Context) =
        this.initFieldsFileFactory()
        this.context = context

proc newFileFactory*(context: Context): FileFactory =
    result = jnewNamed(FileFactory(), "org.allbinary.logic.io.file.FileFactory")
    initFileFactory(result, context)

proc getInstance*(t: typedesc[FileFactory]): FileFactory {.discardable.} =
        return FileFactory.SINGLETON

method isFile*(this: FileFactory, path: string): bool {.base, discardable.} =
        try:
            this.context.openFileInput(path)
            return true
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "FileNotFoundException"):
                let e = jexception
                return false
            else:
                raise jcaught

method getContext*(this: FileFactory): Context {.base, discardable.} =
        return this.context

method getFile*(this: FileFactory, filePath: string): AbFile {.base, discardable.} =
        return AbFile.createAbFileFromRawPath(filePath)

method getInstance*(this: FileFactory, file: AbFile, childFilePath: string): AbFile {.base, discardable.} =
        return AbFile.createAbFileWithChild(file, childFilePath)

when defined(jStaticCheck):
    proc jStaticCheckFileFactory() {.used.} =
        discard FileFactory.getInstance()
        discard FileFactory.SINGLETON


when defined(jClinits):
    proc jclinitFileFactory*() =
        discard FileFactory.SINGLETON


