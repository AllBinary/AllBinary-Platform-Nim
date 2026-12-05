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
# package org.allbinary.gui.dialog

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/File as FileModule
export FileModule

type
    FileJDialogListenerInterface* = ref object of JObject

proc newFileJDialogListenerInterface*(): FileJDialogListenerInterface = FileJDialogListenerInterface()



method onFiles*(this: FileJDialogListenerInterface, files: JArray[JFile]) {.base.} =
        raise newJException("AbstractMethodError", "onFiles")

