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
# package org.allbinary.graphics.j2me.workarea

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import java/awt/event/KeyListener as KeyListenerModule
export KeyListenerModule

type
    WorkAreaJPanelInterface* = ref object of KeyListener

proc newWorkAreaJPanelInterface*(): WorkAreaJPanelInterface = WorkAreaJPanelInterface()



method getName*(this: WorkAreaJPanelInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "getName")

method deselect*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "deselect")

method select*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "select")

method changeZoom*(this: WorkAreaJPanelInterface, factor: int32) =
        raise newJException("AbstractMethodError", "changeZoom")

method explodeAll*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "explodeAll")

method autoRotate*(this: WorkAreaJPanelInterface, increments: int32, totalAngle: int32) =
        raise newJException("AbstractMethodError", "autoRotate")

method autoExplode*(this: WorkAreaJPanelInterface, numberOfFrames: int32, explodeType: int32) =
        raise newJException("AbstractMethodError", "autoExplode")

method autoMirror*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "autoMirror")

method play*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "play")

method stop*(this: WorkAreaJPanelInterface) =
        raise newJException("AbstractMethodError", "stop")

method isPlaying*(this: WorkAreaJPanelInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "isPlaying")

method toDocument*(this: WorkAreaJPanelInterface): Document {.discardable.} =
        raise newJException("AbstractMethodError", "toDocument")

