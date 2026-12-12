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
# package org.allbinary.media.image.filter

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/File as FileModule
export FileModule

#TWB - replace with file visitor version
type
    ImageFileFilter* = ref object of FileFilter

proc newImageFileFilter*(): ImageFileFilter
method accept*(this: ImageFileFilter, f: JFile): bool {.discardable.}
method getDescription*(this: ImageFileFilter): string {.discardable.}



proc initImageFileFilter*(this: ImageFileFilter) =
    when declared(initFileFilter): initFileFilter(this)

proc newImageFileFilter*(): ImageFileFilter =
    result = jnewNamed(ImageFileFilter(), "org.allbinary.media.image.filter.ImageFileFilter")
    initImageFileFilter(result)

method accept*(this: ImageFileFilter, f: JFile): bool {.discardable.} =
        if f.isDirectory():
            return true
        var s: string = f.getName()
        var i: int32 = jLastIndexOf(s, uint16(ord('.')))
        if i > 0 and i < jLength(s) -% 1:
            var ext: string = jToLowerCase(jSubstring(s, i +% 1))
            if (ext == "jpg") or (ext == "jpeg"):
                return true
        return false

method getDescription*(this: ImageFileFilter): string {.discardable.} =
        return "Accepts .jpg and .jpeg files"

when declared(newImageFileFilterHook0):
    newImageFileFilterHook0 = proc (): FileFilter = newImageFileFilter()

