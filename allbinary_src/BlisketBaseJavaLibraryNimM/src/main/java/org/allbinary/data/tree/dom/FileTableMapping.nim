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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    FileTableMapping* = ref object of TableMappingInterface
        file*: AbFile

proc newFileTableMapping*(file: AbFile): FileTableMapping
proc initFileTableMapping*(this: FileTableMapping, file: AbFile)
method getKey*(this: FileTableMapping): JObject {.discardable.}
method toVector*(this: FileTableMapping): BasicArrayList {.discardable.}
method toHashMap*(this: FileTableMapping): HashMap {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/file/FileData as FileDataModule
export FileDataModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/io/path/PathUtil as PathUtilModule
export PathUtilModule


# Java field initializers run after the base initializer
proc initFieldsFileTableMapping(this: FileTableMapping) =
    
    discard

proc initFileTableMapping*(this: FileTableMapping, file: AbFile) =
        this.initFieldsFileTableMapping()
        this.file = file

proc newFileTableMapping*(file: AbFile): FileTableMapping =
    result = jnewNamed(FileTableMapping(), "org.allbinary.data.tree.dom.FileTableMapping")
    initFileTableMapping(result, file)

method getKey*(this: FileTableMapping): JObject {.discardable.} =
        return JObject(JObject(this.file.getPath()))

method toVector*(this: FileTableMapping): BasicArrayList {.discardable.} =
        let filePropertyVector: BasicArrayList = newBasicArrayListD()
        filePropertyVector.add(this.file.getAbsolutePath())
        filePropertyVector.add(this.file.getCanonicalPath())
        filePropertyVector.add(this.file.getName())
        filePropertyVector.add(this.file.getParent())
        filePropertyVector.add(this.file.getPath())
        return filePropertyVector

method toHashMap*(this: FileTableMapping): HashMap {.discardable.} =
        let filePropertyHashMap: HashMap = StdUtil.getInstance().createHashMap()
        let pathData: AbPathData = AbPathData.getInstance()
        let pathUtil: PathUtil = PathUtil.getInstance()
        let rootFileName: string = pathData.getNameFromPath(pathUtil.getWithoutExtension(this.file.getPath()))
        let fileData: FileData = FileData.getInstance()
        filePropertyHashMap.put(fileData.ROOT_NAME, rootFileName)
        filePropertyHashMap.put(fileData.ISFILE, jstr(this.file.isFile()).toString())
        filePropertyHashMap.put(fileData.ISDIRECTORY, jstr(this.file.isDirectory()).toString())
        filePropertyHashMap.put(fileData.ISHIDDEN, jstr(this.file.isHidden()).toString())
        filePropertyHashMap.put(fileData.ISABSOLUTE, jstr(this.file.isAbsolute()).toString())
        filePropertyHashMap.put(fileData.ABSOLUTE_PATH, this.file.getAbsolutePath())
        filePropertyHashMap.put(fileData.CANONICAL_PATH, this.file.getCanonicalPath())
        filePropertyHashMap.put(fileData.NAME, this.file.getName())
        filePropertyHashMap.put(fileData.PARENT, this.file.getParent())
        filePropertyHashMap.put(fileData.PATH, this.file.getPath())
        return filePropertyHashMap

