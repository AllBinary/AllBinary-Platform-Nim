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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule

type
    SubDirectory* = ref object of JObject
        directory*: Directory

proc newSubDirectory*(): SubDirectory
proc initSubDirectory*(this: SubDirectory)
proc getInstance*(t: typedesc[SubDirectory]): SubDirectory {.discardable.}
method search*(this: SubDirectory, fileFilter: FileFilter, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: SubDirectory, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: SubDirectory, searchValue: string, file: AbFile): BasicArrayList {.base, discardable.}
method search*(this: SubDirectory, level: int32, file: AbFile): BasicArrayList {.base, discardable.}
proc toString*(t: typedesc[SubDirectory], files: BasicArrayList): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var SubDirectory_instanceValue: SubDirectory
var SubDirectory_instanceSet = false
var SubDirectory_instanceFailed = false
proc instance*(t: typedesc[SubDirectory]): SubDirectory =
    if not SubDirectory_instanceSet:
        SubDirectory_instanceSet = true
        try:
            SubDirectory_instanceValue = newSubDirectory()
        except JException:
            SubDirectory_instanceFailed = true
            raise
    elif SubDirectory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SubDirectory")
    SubDirectory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSubDirectory(this: SubDirectory) =
    this.directory = Directory.getInstance()
    discard

proc getInstance*(t: typedesc[SubDirectory]): SubDirectory {.discardable.} =
        return SubDirectory.instance

proc initSubDirectory*(this: SubDirectory) =
        this.initFieldsSubDirectory()
        discard

proc newSubDirectory*(): SubDirectory =
    result = jnewNamed(SubDirectory(), "org.allbinary.logic.io.file.directory.SubDirectory")
    initSubDirectory(result)

method search*(this: SubDirectory, fileFilter: FileFilter, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.directory.search(fileFilter, file, true)

method search*(this: SubDirectory, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.directory.search(file, true)

method search*(this: SubDirectory, searchValue: string, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.directory.search(searchValue, file, true)

method search*(this: SubDirectory, level: int32, file: AbFile): BasicArrayList {.base, discardable.} =
        return this.directory.search(level, file, true)

proc toString*(t: typedesc[SubDirectory], files: BasicArrayList): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        let NEW_LINE: string = CommonSeps.getInstance().NEW_LINE
        let size: int32 = files.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var file: AbFile = AbFile(JObject(files.get(index)))
                stringBuffer.append(file.getPath())
                stringBuffer.append(NEW_LINE)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckSubDirectory() {.used.} =
        discard SubDirectory.getInstance()
        discard SubDirectory.toString(default(BasicArrayList))
        discard SubDirectory.instance


when defined(jClinits):
    proc jclinitSubDirectory*() =
        discard SubDirectory.instance


