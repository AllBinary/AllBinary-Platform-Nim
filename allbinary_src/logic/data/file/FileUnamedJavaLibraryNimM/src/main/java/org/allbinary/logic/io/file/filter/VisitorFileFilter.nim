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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/io/File as FileModule
export FileModule
import java/io/FileFilter as FileFilterModule
export FileFilterModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/util/visitor/VisitorInterface as VisitorInterfaceModule
export VisitorInterfaceModule

type
    VisitorFileFilter* = ref object of FileFilter
        booleanVisitorInterface*: VisitorInterface

proc newVisitorFileFilter*(booleanVisitorInterface: VisitorInterface): VisitorFileFilter
proc initVisitorFileFilter*(this: VisitorFileFilter, booleanVisitorInterface: VisitorInterface)
method accept*(this: VisitorFileFilter, file: JFile): bool {.discardable.}
method accept*(this: VisitorFileFilter, file: AbFile): bool {.discardable.}

import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule


# Java field initializers run after the base initializer
proc initFieldsVisitorFileFilter(this: VisitorFileFilter) =
    
    discard

proc initVisitorFileFilter*(this: VisitorFileFilter, booleanVisitorInterface: VisitorInterface) =
        this.initFieldsVisitorFileFilter()
        this.booleanVisitorInterface = booleanVisitorInterface

proc newVisitorFileFilter*(booleanVisitorInterface: VisitorInterface): VisitorFileFilter =
    result = jnewNamed(VisitorFileFilter(), "org.allbinary.logic.io.file.filter.VisitorFileFilter")
    initVisitorFileFilter(result, booleanVisitorInterface)

method accept*(this: VisitorFileFilter, file: JFile): bool {.discardable.} =
        var abFile: AbFile = FileWrapperUtil.wrapFile(file)
        var isFileAcceptable: bool = (jUnboxBoolean(this.booleanVisitorInterface.visit(abFile))).booleanValue()
        return isFileAcceptable or file.isDirectory()

method accept*(this: VisitorFileFilter, file: AbFile): bool {.discardable.} =
        var isFileAcceptable: bool = (jUnboxBoolean(this.booleanVisitorInterface.visit(file))).booleanValue()
        return isFileAcceptable or file.isDirectory()

