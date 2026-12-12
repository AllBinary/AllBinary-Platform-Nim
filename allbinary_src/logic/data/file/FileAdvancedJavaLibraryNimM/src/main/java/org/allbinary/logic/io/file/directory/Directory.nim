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
# package org.allbinary.logic.io.file.directory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/FileFilter as FileFilterModule
export FileFilterModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    Directory* = ref object of JObject

proc newDirectory*(): Directory
proc initDirectory*(this: Directory)
proc getInstance*(t: typedesc[Directory]): Directory {.discardable.}
method create*(this: Directory, directoryAbPath: AbPath): bool {.base, discardable.}
method remove*(this: Directory, existingDirectoryAbPath: AbPath) {.base.}
method create*(this: Directory, directory: string): bool {.base, discardable.}
method remove*(this: Directory, existingDirectory: string) {.base.}
method search*(this: Directory, fileFilter: FileFilter, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: Directory, fileFilter: FileFilter, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.}
method search*(this: Directory, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: Directory, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.}
method search*(this: Directory, searchValue: string, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: Directory, searchValue: string, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.}
method search*(this: Directory, level: int32, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: Directory, level: int32, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var Directory_instanceValue: Directory
var Directory_instanceSet = false
var Directory_instanceFailed = false
proc instance*(t: typedesc[Directory]): Directory =
    if not Directory_instanceSet:
        Directory_instanceSet = true
        try:
            Directory_instanceValue = newDirectory()
        except JException:
            Directory_instanceFailed = true
            raise
    elif Directory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Directory")
    Directory_instanceValue


proc getInstance*(t: typedesc[Directory]): Directory {.discardable.} =
        return Directory.instance

proc initDirectory*(this: Directory) =
        discard
        discard

proc newDirectory*(): Directory =
    result = jnewNamed(Directory(), "org.allbinary.logic.io.file.directory.Directory")
    initDirectory(result)

method create*(this: Directory, directoryAbPath: AbPath): bool {.base, discardable.} =
        return this.create(directoryAbPath.toFileSystemString())

method remove*(this: Directory, existingDirectoryAbPath: AbPath) {.base.} =
        this.remove(existingDirectoryAbPath.toFileSystemString())

method create*(this: Directory, directory: string): bool {.base, discardable.} =
        try:
            let directoryFile: AbFile = FileFactory.getInstance().getInstance(directory)
            if (not directoryFile.isDirectory()):
                PreLogUtil.put(jstr("Creating Directories: ") & jstr(directory), this, "create")
                if (not directoryFile.mkdirs()):
                    return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE(jstr("Error Creating Directories: ") & jstr(directory), this, "create", e)
            return false

method remove*(this: Directory, existingDirectory: string) {.base.} =
        let existingDirectoryFile: AbFile = FileFactory.getInstance().getInstance(existingDirectory)
        if existingDirectoryFile.isDirectory():
            if existingDirectoryFile.list().length > 0:
                raise newJException("Exception", jstr(jstr("Did not remove category: ") & jstr(existingDirectory)) & jstr(" because files exist"))
            elif existingDirectoryFile.delete():
                PreLogUtil.put(jstr("Successfully Removed: ") & jstr(existingDirectory), "Directory", "remove")
        else:
            raise newJException("Exception", jstr("Category Directory Is Missing:") & jstr(existingDirectory))

method search*(this: Directory, fileFilter: FileFilter, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.search(fileFilter, file, false)

method search*(this: Directory, fileFilter: FileFilter, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.} =
        let fileList: BasicArrayList = newBasicArrayListD()
        var recursiveFileList: BasicArrayList = nil
        if file.isDirectory():
            let fileArray: JArray[JObject] = file.listFilesFileFilter(fileFilter)
            if (jIsNil(fileArray)):
                return fileList
            let files: JArray[AbFile] = FileWrapperUtil.wrapFiles(fileArray)
            if (jIsNil(files)):
                return fileList
            let size: int32 = files.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    fileList.add(files[index])
                    if isRecursiveSearch:
                        recursiveFileList = this.search(fileFilter, files[index], isRecursiveSearch)
                        fileList.addAllList(recursiveFileList)
        return fileList

method search*(this: Directory, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.search(file, false)

method search*(this: Directory, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.} =
        let fileList: BasicArrayList = newBasicArrayListD()
        var recursiveFileList: BasicArrayList = nil
        if file.isDirectory():
            let fileArray: JArray[JObject] = file.listFiles()
            if (jIsNil(fileArray)):
                return fileList
            let files: JArray[AbFile] = FileWrapperUtil.wrapFiles(fileArray)
            if (jIsNil(files)):
                return fileList
            block:
                var index: int32 = 0
                while index < files.length:
                    defer: index = index +% 1
                    fileList.add(files[index])
                    if isRecursiveSearch:
                        recursiveFileList = this.search(files[index], isRecursiveSearch)
                        fileList.addAllList(recursiveFileList)
        return fileList

method search*(this: Directory, searchValue: string, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.search(searchValue, file, false)

method search*(this: Directory, searchValue: string, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.} =
        let fileList: BasicArrayList = newBasicArrayListD()
        var recursiveFileList: BasicArrayList = nil
        if file.isDirectory():
            let fileArray: JArray[JObject] = file.listFiles()
            if (jIsNil(fileArray)):
                return fileList
            let files: JArray[AbFile] = FileWrapperUtil.wrapFiles(fileArray)
            if (jIsNil(files)):
                return fileList
            block:
                var index: int32 = 0
                while index < files.length:
                    defer: index = index +% 1
                    if files[index].getPath().indexOf(searchValue) >= 0:
                        fileList.add(files[index])
                    if isRecursiveSearch:
                        recursiveFileList = this.search(searchValue, files[index], isRecursiveSearch)
                        fileList.addAllList(recursiveFileList)
        return fileList

method search*(this: Directory, level: int32, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.search(level, file, false)

method search*(this: Directory, level: int32, file: AbFile, isRecursiveSearch: bool): BasicArrayList {.base, discardable.} =
        let fileList: BasicArrayList = newBasicArrayListD()
        var recursiveFileList: BasicArrayList = nil
        if file.isDirectory():
            let fileArray: JArray[JObject] = file.listFiles()
            if (jIsNil(fileArray)):
                return fileList
            let files: JArray[AbFile] = FileWrapperUtil.wrapFiles(fileArray)
            if (jIsNil(files)):
                return fileList
            block:
                var index: int32 = 0
                while index < files.length:
                    defer: index = index +% 1
                    fileList.add(files[index])
                    if level <= 0:
                        return fileList
                    recursiveFileList = this.search(level -% 1, files[index], isRecursiveSearch)
                    fileList.addAllList(recursiveFileList)
        return fileList

when defined(jStaticCheck):
    proc jStaticCheckDirectory() {.used.} =
        discard Directory.getInstance()
        discard Directory.instance


when defined(jClinits):
    proc jclinitDirectory*() =
        discard Directory.instance


