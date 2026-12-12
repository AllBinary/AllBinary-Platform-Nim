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
# package org.allbinary.graphics.pipeline

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/pipeline/BasicGraphicsPipeline as BasicGraphicsPipelineModule
export BasicGraphicsPipelineModule

type
    GraphicsPipeline* = ref object of BasicGraphicsPipeline

proc newGraphicsPipeline*(points: BasicArrayList): GraphicsPipeline
proc initGraphicsPipeline*(this: GraphicsPipeline, points: BasicArrayList)
method rotateTheta*(this: GraphicsPipeline, aTheta: float64) {.base.}

import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


proc initGraphicsPipeline*(this: GraphicsPipeline, points: BasicArrayList) =
        initBasicGraphicsPipeline(this, points)

proc newGraphicsPipeline*(points: BasicArrayList): GraphicsPipeline =
    result = jnewNamed(GraphicsPipeline(), "org.allbinary.graphics.pipeline.GraphicsPipeline")
    initGraphicsPipeline(result, points)

method rotateTheta*(this: GraphicsPipeline, aTheta: float64) {.base.} =
        var newVector: BasicArrayList = newBasicArrayListD()
        var size: int32 = this.pointBasicArrayList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var secondPoint: GPoint = GPoint(JObject(this.pointBasicArrayList.get(index)))
                var secondX: float64 = (float64(float64(secondPoint.getX())) * jcos(aTheta)) - (float64(float64(secondPoint.getY())) * jsin(aTheta))
                var secondY: float64 = (float64(float64(secondPoint.getX())) * jsin(aTheta)) + (float64(float64(secondPoint.getY())) * jcos(aTheta))
                var point: GPoint = PointFactory.getInstance().createXY((jToInt32(float64(secondX))), (jToInt32(float64(secondY))))
                newVector.add(point)
        this.pointBasicArrayList = newVector

when declared(newGraphicsPipelineHook1):
    newGraphicsPipelineHook1 = proc (points: BasicArrayList): BasicGraphicsPipeline = newGraphicsPipeline(points)

