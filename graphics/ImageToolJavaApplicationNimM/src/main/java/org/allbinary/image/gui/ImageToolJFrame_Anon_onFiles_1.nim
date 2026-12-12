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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/io/File as FileModule
export FileModule
import java/util/Comparator as ComparatorModule
export ComparatorModule

type
    ImageToolJFrame_Anon_onFiles_1* = ref object of Comparator

proc newImageToolJFrame_Anon_onFiles_1*(): ImageToolJFrame_Anon_onFiles_1
proc initImageToolJFrame_Anon_onFiles_1*(this: ImageToolJFrame_Anon_onFiles_1)
method compare*(this: ImageToolJFrame_Anon_onFiles_1, file1: JFile, file2: JFile): int32 {.discardable.}
method extractIndexNumberIfAnyFromFileName*(this: ImageToolJFrame_Anon_onFiles_1, name: string): int32 {.discardable.}



proc initImageToolJFrame_Anon_onFiles_1*(this: ImageToolJFrame_Anon_onFiles_1) =
        discard
        discard

proc newImageToolJFrame_Anon_onFiles_1*(): ImageToolJFrame_Anon_onFiles_1 =
    result = jnewNamed(ImageToolJFrame_Anon_onFiles_1(), "org.allbinary.image.gui.ImageToolJFrame_Anon_onFiles_1")
    initImageToolJFrame_Anon_onFiles_1(result)

method compare*(this: ImageToolJFrame_Anon_onFiles_1, file1: JFile, file2: JFile): int32 {.discardable.} =
        let fileNameIndexValue1: int32 = this.extractIndexNumberIfAnyFromFileName(file1.getName())
        let fileNameIndexValue2: int32 = this.extractIndexNumberIfAnyFromFileName(file2.getName())
        return fileNameIndexValue1 -% fileNameIndexValue2

method extractIndexNumberIfAnyFromFileName*(this: ImageToolJFrame_Anon_onFiles_1, name: string): int32 {.discardable.} =
        var i: int32 = 0
        try:
            let start: int32 = jLastIndexOf(name, uint16(ord('_'))) +% 1
            let `end`: int32 = jLastIndexOf(name, uint16(ord('.')))
            let number: string = jSubstring(name, start, `end`)
            i = jParseInt(number)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            i = 0
        return i

