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
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/logic/io/file/directory/SubDirectory as SubDirectoryModule
export SubDirectoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    FileListFetcher* = ref object of JObject
        subDirectory*: SubDirectory

proc newFileListFetcher*(): FileListFetcher
proc getInstance*(t: typedesc[FileListFetcher]): FileListFetcher {.discardable.}
method getFiles*(this: FileListFetcher, path: string): BasicArrayList {.base, discardable.}
method getFiles*(this: FileListFetcher, path: string, includeExtensions: JArray[string]): BasicArrayList {.base, discardable.}
method getFiles*(this: FileListFetcher, path: string, includeExtension: string): BasicArrayList {.base, discardable.}
method getFiles*(this: FileListFetcher, path: string, pathIncludes: string, includeExtension: string): BasicArrayList {.base, discardable.}
method getTrackedFiles*(this: FileListFetcher, path: string, includeExtensions: JArray[string]): BasicArrayList {.base, discardable.}
method getTrackedFiles*(this: FileListFetcher, path: string, includeExtension: string): BasicArrayList {.base, discardable.}
method getDirectories*(this: FileListFetcher, path: string): BasicArrayList {.base, discardable.}

import org/allbinary/logic/io/file/directory/DirectoryBooleanFileVisitor as DirectoryBooleanFileVisitorModule
export DirectoryBooleanFileVisitorModule
import org/allbinary/logic/io/file/directory/DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor as DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorModule
export DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorModule
import org/allbinary/logic/io/file/directory/DirectoryOrIncludeFileExtensionBooleanFileVisitor as DirectoryOrIncludeFileExtensionBooleanFileVisitorModule
export DirectoryOrIncludeFileExtensionBooleanFileVisitorModule
import org/allbinary/logic/io/file/filter/VisitorFileFilter as VisitorFileFilterModule
export VisitorFileFilterModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

var FileListFetcher_instanceValue: FileListFetcher
var FileListFetcher_instanceSet = false
var FileListFetcher_instanceFailed = false
proc instance*(t: typedesc[FileListFetcher]): FileListFetcher =
    if not FileListFetcher_instanceSet:
        FileListFetcher_instanceSet = true
        try:
            FileListFetcher_instanceValue = newFileListFetcher()
        except JException:
            FileListFetcher_instanceFailed = true
            raise
    elif FileListFetcher_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FileListFetcher")
    FileListFetcher_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFileListFetcher(this: FileListFetcher) =
    this.subDirectory = SubDirectory.getInstance()
    discard

proc initFileListFetcher*(this: FileListFetcher) =
    this.initFieldsFileListFetcher()

proc newFileListFetcher*(): FileListFetcher =
    result = jnewNamed(FileListFetcher(), "org.allbinary.logic.io.file.FileListFetcher")
    initFileListFetcher(result)

proc getInstance*(t: typedesc[FileListFetcher]): FileListFetcher {.discardable.} =
        return FileListFetcher.instance

method getFiles*(this: FileListFetcher, path: string): BasicArrayList {.base, discardable.} =
        try:
            let files: BasicArrayList = this.subDirectory.search(AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getFiles*(this: FileListFetcher, path: string, includeExtensions: JArray[string]): BasicArrayList {.base, discardable.} =
        try:
            let includeExtensionBasicArrayList: BasicArrayList = newBasicArrayListD()
            let size: int32 = includeExtensions.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    includeExtensionBasicArrayList.add(includeExtensions[index])
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList))
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getFiles*(this: FileListFetcher, path: string, includeExtension: string): BasicArrayList {.base, discardable.} =
        try:
            let includeExtensionBasicArrayList: BasicArrayList = newBasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList))
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getFiles*(this: FileListFetcher, path: string, pathIncludes: string, includeExtension: string): BasicArrayList {.base, discardable.} =
        try:
            let includeExtensionBasicArrayList: BasicArrayList = newBasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList, pathIncludes))
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getTrackedFiles*(this: FileListFetcher, path: string, includeExtensions: JArray[string]): BasicArrayList {.base, discardable.} =
        try:
            let includeExtensionBasicArrayList: BasicArrayList = newBasicArrayListD()
            let size: int32 = includeExtensions.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    includeExtensionBasicArrayList.add(includeExtensions[index])
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList))
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getTrackedFiles*(this: FileListFetcher, path: string, includeExtension: string): BasicArrayList {.base, discardable.} =
        try:
            let includeExtensionBasicArrayList: BasicArrayList = newBasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList))
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

method getDirectories*(this: FileListFetcher, path: string): BasicArrayList {.base, discardable.} =
        try:
            let visitorFileFilter: VisitorFileFilter = newVisitorFileFilter(newDirectoryBooleanFileVisitor())
            let files: BasicArrayList = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path))
            return files
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            e.printStackTrace()
            echo jstr(jstr(jstr(jstr("Error: ") & jstr(e)) & jstr("\nMsg: ")) & jstr(e.getMessage()))
        return nil

when defined(jStaticCheck):
    proc jStaticCheckFileListFetcher() {.used.} =
        discard FileListFetcher.getInstance()
        discard FileListFetcher.instance


when defined(jClinits):
    proc jclinitFileListFetcher*() =
        discard FileListFetcher.instance


