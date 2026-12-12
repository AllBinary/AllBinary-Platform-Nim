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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule

type
    LogoImageFileUtil* = ref object of JObject
        directory*: Directory
        fileName*: string
        imageFileAbPath*: AbPath

proc newLogoImageFileUtil*(imageAbPath: AbPath, imageFile: string): LogoImageFileUtil
proc initLogoImageFileUtil*(this: LogoImageFileUtil, imageAbPath: AbPath, imageFile: string)
method saveFiles*(this: LogoImageFileUtil, fileItem: FileItem) {.base.}

import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule


# Java field initializers run after the base initializer
proc initFieldsLogoImageFileUtil(this: LogoImageFileUtil) =
    this.directory = Directory.getInstance()
    
    
    discard

proc initLogoImageFileUtil*(this: LogoImageFileUtil, imageAbPath: AbPath, imageFile: string) =
        this.initFieldsLogoImageFileUtil()
        this.fileName = imageFile
        this.imageFileAbPath = imageAbPath

proc newLogoImageFileUtil*(imageAbPath: AbPath, imageFile: string): LogoImageFileUtil =
    result = jnewNamed(LogoImageFileUtil(), "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil")
    initLogoImageFileUtil(result, imageAbPath, imageFile)

method saveFiles*(this: LogoImageFileUtil, fileItem: FileItem) {.base.} =
        if (jIsNil(this.fileName)):
            raise newJException("Exception", "Image File Name Was Null")
        if (not this.directory.create(this.imageFileAbPath)):
            raise newJException("Exception", "Unable to save file to non creatable directory")
        let originalImageFile: AbFile = AbFile.createAbFile(jstr(this.imageFileAbPath.toString()) & jstr(this.fileName))
        originalImageFile.createNewFile()
        FileUtil.getInstance().write(newByteArrayInputStream(fileItem.get()), originalImageFile)

