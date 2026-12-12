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
# package org.allbinary.logic.communication.http.file.upload

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/apache/commons/fileupload/FileItemFactory as FileItemFactoryModule
export FileItemFactoryModule
import org/apache/commons/fileupload/FileItemIterator as FileItemIteratorModule
export FileItemIteratorModule
import org/apache/commons/fileupload/FileUpload as FileUploadModule
export FileUploadModule

type
    AbFileUpload* = ref object of FileUpload

proc newAbFileUpload*(fileItemFactory: FileItemFactory): AbFileUpload
proc initAbFileUpload*(this: AbFileUpload, fileItemFactory: FileItemFactory)
method getItemIterator*(this: AbFileUpload, request: HttpServletRequest): FileItemIterator {.discardable.}

import org/apache/commons/fileupload/FileUploadException as FileUploadExceptionModule
export FileUploadExceptionModule
import org/apache/commons/fileupload/servlet/ServletRequestContext as ServletRequestContextModule
export ServletRequestContextModule


proc initAbFileUpload*(this: AbFileUpload, fileItemFactory: FileItemFactory) =
        initFileUpload(this, fileItemFactory)

proc newAbFileUpload*(fileItemFactory: FileItemFactory): AbFileUpload =
    result = jnewNamed(AbFileUpload(), "org.allbinary.logic.communication.http.file.upload.AbFileUpload")
    initAbFileUpload(result, fileItemFactory)

method getItemIterator*(this: AbFileUpload, request: HttpServletRequest): FileItemIterator {.discardable.} =
        return procCall(FileUpload(this).getItemIterator(newServletRequestContext(request)))

when declared(newAbFileUploadHook1):
    newAbFileUploadHook1 = proc (fileItemFactory: FileItemFactory): FileUpload = newAbFileUpload(fileItemFactory)

