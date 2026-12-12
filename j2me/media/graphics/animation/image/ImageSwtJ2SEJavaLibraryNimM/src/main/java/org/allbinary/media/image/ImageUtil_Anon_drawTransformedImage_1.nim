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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/eclipse/swt/events/PaintEvent as JQ_org_eclipse_swt_events_PaintEventModule
export JQ_org_eclipse_swt_events_PaintEventModule
import org/eclipse/swt/events/PaintListener as PaintListenerModule
export PaintListenerModule
import org/eclipse/swt/graphics/Image as JQ_org_eclipse_swt_graphics_ImageModule
export JQ_org_eclipse_swt_graphics_ImageModule

type
    ImageUtil_Anon_drawTransformedImage_1* = ref object of PaintListener
        dx*: int32
        dy*: int32
        image*: JQ_org_eclipse_swt_graphics_ImageModule.Image
        width*: int32
        height*: int32

proc newImageUtil_Anon_drawTransformedImage_1*(dx: int32, dy: int32, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, width: int32, height: int32): ImageUtil_Anon_drawTransformedImage_1
proc initImageUtil_Anon_drawTransformedImage_1*(this: ImageUtil_Anon_drawTransformedImage_1, dx: int32, dy: int32, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, width: int32, height: int32)
method paintControl*(this: ImageUtil_Anon_drawTransformedImage_1, event: JQ_org_eclipse_swt_events_PaintEventModule.PaintEvent)

import org/eclipse/swt/SWT as SWTModule
export SWTModule
import org/eclipse/swt/graphics/GC as GCModule
export GCModule
import org/eclipse/swt/graphics/Transform as TransformModule
export TransformModule


# Java field initializers run after the base initializer
proc initFieldsImageUtil_Anon_drawTransformedImage_1(this: ImageUtil_Anon_drawTransformedImage_1) =
    
    
    
    
    
    discard

proc initImageUtil_Anon_drawTransformedImage_1*(this: ImageUtil_Anon_drawTransformedImage_1, dx: int32, dy: int32, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, width: int32, height: int32) =
        when declared(initPaintListener): initPaintListener(this)
        this.initFieldsImageUtil_Anon_drawTransformedImage_1()
        this.dx = dx
        this.dy = dy
        this.image = image
        this.width = width
        this.height = height

proc newImageUtil_Anon_drawTransformedImage_1*(dx: int32, dy: int32, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, width: int32, height: int32): ImageUtil_Anon_drawTransformedImage_1 =
    result = jnewNamed(ImageUtil_Anon_drawTransformedImage_1(), "org.allbinary.media.image.ImageUtil_Anon_drawTransformedImage_1")
    initImageUtil_Anon_drawTransformedImage_1(result, dx, dy, image, width, height)

method paintControl*(this: ImageUtil_Anon_drawTransformedImage_1, event: JQ_org_eclipse_swt_events_PaintEventModule.PaintEvent) =
        let gc: GC = event.gc
        let affineTransform: Transform = newTransform(gc.getDevice())
        affineTransform.translate(this.dx, this.dy)
        gc.setAntialias(SWT.ON)
        gc.setInterpolation(SWT.HIGH)
        gc.drawImage(this.image, 0, 0, this.image.getBounds().width, this.image.getBounds().height, 0, 0, this.width, this.height)

when declared(newImageUtil_Anon_drawTransformedImage_1Hook5):
    newImageUtil_Anon_drawTransformedImage_1Hook5 = proc (dx: int32, dy: int32, image: JQ_org_eclipse_swt_graphics_ImageModule.Image, width: int32, height: int32): PaintListener = newImageUtil_Anon_drawTransformedImage_1(dx, dy, image, width, height)

