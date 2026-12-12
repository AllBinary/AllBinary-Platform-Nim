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
# package org.allbinary.logic.io.file.filter

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/FileFilter as FileFilterModule
export FileFilterModule

type
    BasicFileFilterUtil* = ref object of JObject

proc newBasicFileFilterUtil*(): BasicFileFilterUtil
proc initBasicFileFilterUtil*(this: BasicFileFilterUtil)
proc getInstance*(t: typedesc[BasicFileFilterUtil], extension: string): FileFilter {.discardable.}

import org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor as IncludeFileExtensionsBooleanFileVisitorModule
export IncludeFileExtensionsBooleanFileVisitorModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/io/file/filter/VisitorFileFilter as VisitorFileFilterModule
export VisitorFileFilterModule


proc initBasicFileFilterUtil*(this: BasicFileFilterUtil) =
        discard
        discard

proc newBasicFileFilterUtil*(): BasicFileFilterUtil =
    result = jnewNamed(BasicFileFilterUtil(), "org.allbinary.logic.io.file.filter.BasicFileFilterUtil")
    initBasicFileFilterUtil(result)

proc getInstance*(t: typedesc[BasicFileFilterUtil], extension: string): FileFilter {.discardable.} =
        let vector: BasicArrayList = newBasicArrayListD()
        vector.add(extension)
        let includeFileExtensionsBooleanFileVisitor: IncludeFileExtensionsBooleanFileVisitor = newIncludeFileExtensionsBooleanFileVisitor(vector)
        return FileFilter(JObject(newVisitorFileFilter(includeFileExtensionsBooleanFileVisitor)))

when defined(jStaticCheck):
    proc jStaticCheckBasicFileFilterUtil() {.used.} =
        discard BasicFileFilterUtil.getInstance(default(string))


