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
# package org.allbinary.graphics.canvas.transition.progress

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/activity/SimpleProgressActivityInterface as SimpleProgressActivityInterfaceModule
export SimpleProgressActivityInterfaceModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/graphics/canvas/transition/progress/ProgressCanvas as ProgressCanvasModule
export ProgressCanvasModule

type
    ProgressRunnable* = ref object of ARunnable
        midletActivity*: SimpleProgressActivityInterface
        progressCanvas*: ProgressCanvas

proc newProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable
proc initProgressRunnable*(this: ProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas)
method run*(this: ProgressRunnable)

import org/allbinary/android/activity/MidletActivityBase as MidletActivityBaseModule
export MidletActivityBaseModule


# Java field initializers run after the base initializer
proc initFieldsProgressRunnable(this: ProgressRunnable) =
    
    
    discard

proc initProgressRunnable*(this: ProgressRunnable, midletActivity: Activity, progressCanvas: ProgressCanvas) =
        initARunnable(this)
        this.initFieldsProgressRunnable()
        let midletActivity2: MidletActivityBase = MidletActivityBase(JObject(midletActivity))
        this.midletActivity = SimpleProgressActivityInterface(JObject(midletActivity2))
        this.progressCanvas = progressCanvas

proc newProgressRunnable*(midletActivity: Activity, progressCanvas: ProgressCanvas): ProgressRunnable =
    result = jnewNamed(ProgressRunnable(), "org.allbinary.graphics.canvas.transition.progress.ProgressRunnable")
    initProgressRunnable(result, midletActivity, progressCanvas)

method run*(this: ProgressRunnable) =
        discard

when declared(newProgressRunnableHook2):
    newProgressRunnableHook2 = proc (midletActivity: Activity, progressCanvas: ProgressCanvas): ARunnable = newProgressRunnable(midletActivity, progressCanvas)

