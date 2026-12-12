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
# package org.allbinary.graphics.j2me.workarea.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Double as DoubleModule
export DoubleModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/game/input/GameInputStrings as GameInputStringsModule
export GameInputStringsModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJTreeJPanel as WorkAreaJTreeJPanelModule
export WorkAreaJTreeJPanelModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEvent as MyGraphicItemEventModule
export MyGraphicItemEventModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventListener as MyGraphicItemEventListenerModule
export MyGraphicItemEventListenerModule
import org/allbinary/logic/communication/log/GuiLog as GuiLogModule
export GuiLogModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import java/awt/event/KeyListener as KeyListenerModule
export KeyListenerModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import java/awt/event/MouseListener as MouseListenerModule
export MouseListenerModule
import java/awt/event/MouseMotionListener as MouseMotionListenerModule
export MouseMotionListenerModule
import org/allbinary/graphics/j2me/workarea/canvas/IntegerDimension as IntegerDimensionModule
export IntegerDimensionModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasTreeLabel as CanvasTreeLabelModule
export CanvasTreeLabelModule
import org/allbinary/graphics/j2me/workarea/canvas/Color as ColorModule
export ColorModule
import org/allbinary/graphics/j2me/workarea/canvas/Grid as GridModule
export GridModule
import org/allbinary/graphics/j2me/workarea/canvas/Dimension as DimensionModule
export DimensionModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    CanvasJPanel* = ref object of JPanel
        logUtil*: LogUtil
        guiLog*: GuiLog
        gameInputStrings*: GameInputStrings
        selectedTool*: GraphicItemInterface
        graphicItemHashMap*: HashMap
        canvasDimension*: IntegerDimension
        angle*: float64
        canvasTreeNode*: DefaultMutableTreeNode
        frameLabel*: CanvasTreeLabel
        workAreaJTreeJPanel*: WorkAreaJTreeJPanel
        grid*: Grid

converter jAsMouseListener*(value: CanvasJPanel): MouseListener = cast[MouseListener](value)
converter jAsMouseMotionListener*(value: CanvasJPanel): MouseMotionListener = cast[MouseMotionListener](value)
converter jAsKeyListener*(value: CanvasJPanel): KeyListener = cast[KeyListener](value)
converter jAsMyGraphicItemEventListener*(value: CanvasJPanel): MyGraphicItemEventListener = cast[MyGraphicItemEventListener](value)
proc newCanvasJPanel*(workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, x: int32, y: int32): CanvasJPanel
proc newCanvasJPanel*(workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, canvasDom: CanvasDom): CanvasJPanel
proc initCanvasJPanel*(this: CanvasJPanel, workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, x: int32, y: int32)
proc initCanvasJPanel*(this: CanvasJPanel, workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, canvasDom: CanvasDom)
method initMyComponents*(this: CanvasJPanel)
method getTreeNode*(this: CanvasJPanel): MutableTreeNode {.discardable.}
method initComponents*(this: CanvasJPanel)
method setCanvasSize*(this: CanvasJPanel, x: int32, y: int32)
method setGrid*(this: CanvasJPanel, point: GPoint)
method setGrid*(this: CanvasJPanel, xSize: int32, ySize: int32)
method setDefaultGrid*(this: CanvasJPanel)
method getAngle*(this: CanvasJPanel): float64 {.discardable.}
method setAngle*(this: CanvasJPanel, angle: float64)
method addAngle*(this: CanvasJPanel, angle: float64)
method explodeAll*(this: CanvasJPanel)
method explode*(this: CanvasJPanel, howMuch: int32, explosionType: int32)
method mirror*(this: CanvasJPanel)
method center*(this: CanvasJPanel)
method setNewTool*(this: CanvasJPanel)
method duplicateGraphicItem*(this: CanvasJPanel, graphicItem: GraphicItemInterface)
method duplicateGraphicItemHashMap*(this: CanvasJPanel, hashMap: HashMap)
method getGraphicItemHashMap*(this: CanvasJPanel): HashMap {.discardable.}
method getXPixelsPerWorkAreaPixel*(this: CanvasJPanel): int32 {.discardable.}
method getYPixelsPerWorkAreaPixel*(this: CanvasJPanel): int32 {.discardable.}
method getSelectedTool*(this: CanvasJPanel): GraphicItemInterface {.discardable.}
method drawItems*(this: CanvasJPanel, graphics: Graphics)
method drawGrid*(this: CanvasJPanel, graphics: Graphics)
method paint*(this: CanvasJPanel, graphics: Graphics)
method repaint*(this: CanvasJPanel)
method toDom*(this: CanvasJPanel): Node {.discardable.}
method changed*(this: CanvasJPanel)
method mouseClicked*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mouseEntered*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mouseExited*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mousePressed*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mouseReleased*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mouseDragged*(this: CanvasJPanel, mouseEvent: MouseEvent)
method mouseMoved*(this: CanvasJPanel, mouseEvent: MouseEvent)
method logMouseEvent*(this: CanvasJPanel, mouseEvent: MouseEvent): string {.discardable.}
method keyPressed*(this: CanvasJPanel, keyEvent: KeyEvent)
method keyReleased*(this: CanvasJPanel, keyEvent: KeyEvent)
method keyTyped*(this: CanvasJPanel, keyEvent: KeyEvent)
method delete*(this: CanvasJPanel, evt: MyGraphicItemEvent)
method deselect*(this: CanvasJPanel, evt: MyGraphicItemEvent)
method highlight*(this: CanvasJPanel, evt: MyGraphicItemEvent)
method duplicate*(this: CanvasJPanel): CanvasJPanel {.discardable.}
method duplicate*(this: CanvasJPanel, event: MyGraphicItemEvent)
method rotate*(this: CanvasJPanel, event: MyGraphicItemEvent)
method getCanvasDimension*(this: CanvasJPanel): IntegerDimension {.discardable.}
method setCanvasDimension*(this: CanvasJPanel, canvasDimension: IntegerDimension)
method getGrid*(this: CanvasJPanel): Grid {.discardable.}

var CanvasJPanel_frameValue: int32
var CanvasJPanel_frameSet = false
var CanvasJPanel_frameFailed = false
proc frame*(t: typedesc[CanvasJPanel]): int32 =
    if not CanvasJPanel_frameSet:
        CanvasJPanel_frameSet = true
        try:
            CanvasJPanel_frameValue = 0
        except JException:
            CanvasJPanel_frameFailed = true
            raise
    elif CanvasJPanel_frameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasJPanel")
    CanvasJPanel_frameValue
proc `frame=`*(t: typedesc[CanvasJPanel], value: int32) =
    CanvasJPanel_frameSet = true
    CanvasJPanel_frameValue = value

import org/allbinary/animation/VectorExplosionGenerator as VectorExplosionGeneratorModule
export VectorExplosionGeneratorModule
import org/allbinary/animation/VectorMirrorGenerator as VectorMirrorGeneratorModule
export VectorMirrorGeneratorModule
import org/allbinary/animation/vector/VectorCenterGenerator as VectorCenterGeneratorModule
export VectorCenterGeneratorModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/j2me/GraphicsException as GraphicsExceptionModule
export GraphicsExceptionModule
import org/allbinary/graphics/j2me/StatusFactory as StatusFactoryModule
export StatusFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemFactory as GraphicItemFactoryModule
export GraphicItemFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/graphics/j2me/workarea/tools/MouseStrings as MouseStringsModule
export MouseStringsModule
import org/allbinary/graphics/j2me/workarea/tools/Points as PointsModule
export PointsModule
import org/allbinary/graphics/j2me/workarea/tools/ToolFactory as ToolFactoryModule
export ToolFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/event/MyGraphicItemEventService as MyGraphicItemEventServiceModule
export MyGraphicItemEventServiceModule
import org/allbinary/graphics/pipeline/RandomRotationFactory as RandomRotationFactoryModule
export RandomRotationFactoryModule
import org/allbinary/log/LOGGING as LOGGINGModule
export LOGGINGModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var CanvasJPanel_gridColorValue: Color
var CanvasJPanel_gridColorSet = false
var CanvasJPanel_gridColorFailed = false
proc gridColor*(t: typedesc[CanvasJPanel]): Color =
    if not CanvasJPanel_gridColorSet:
        CanvasJPanel_gridColorSet = true
        try:
            CanvasJPanel_gridColorValue = newColor(BasicColorFactory.getInstance().WHITE.intValue())
        except JException:
            CanvasJPanel_gridColorFailed = true
            raise
    elif CanvasJPanel_gridColorFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasJPanel")
    CanvasJPanel_gridColorValue

var CanvasJPanel_backgroundColorValue: Color
var CanvasJPanel_backgroundColorSet = false
var CanvasJPanel_backgroundColorFailed = false
proc backgroundColor*(t: typedesc[CanvasJPanel]): Color =
    if not CanvasJPanel_backgroundColorSet:
        CanvasJPanel_backgroundColorSet = true
        try:
            CanvasJPanel_backgroundColorValue = newColor(BasicColorFactory.getInstance().CLEAR_COLOR.intValue())
        except JException:
            CanvasJPanel_backgroundColorFailed = true
            raise
    elif CanvasJPanel_backgroundColorFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasJPanel")
    CanvasJPanel_backgroundColorValue


# Java field initializers run after the base initializer
proc initFieldsCanvasJPanel(this: CanvasJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.guiLog = GuiLog.getInstance()
    this.gameInputStrings = GameInputStrings.getInstance()
    this.selectedTool = nil
    
    
    this.angle = 0.0
    
    
    
    
    discard

proc initCanvasJPanel*(this: CanvasJPanel, workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, x: int32, y: int32) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsCanvasJPanel()
        this.grid = newGrid()
        try:
            this.workAreaJTreeJPanel = workAreaJTreeJPanel
            this.initComponents()
            this.initMyComponents()
            this.setSize(dimension)
            this.setCanvasSize(x, y)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.GRAPHICSCREATION):
                this.guiLog.put("Constructor Error", this, "contructor", e)

proc newCanvasJPanel*(workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, x: int32, y: int32): CanvasJPanel =
    result = jnewNamed(CanvasJPanel(), "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel")
    initCanvasJPanel(result, workAreaJTreeJPanel, dimension, x, y)

proc initCanvasJPanel*(this: CanvasJPanel, workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, canvasDom: CanvasDom) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsCanvasJPanel()
        this.grid = newGrid(canvasDom.getGrid())
        try:
            this.workAreaJTreeJPanel = workAreaJTreeJPanel
            this.initComponents()
            this.initMyComponents()
            this.setSize(dimension)
            this.setCanvasSize(canvasDom.getDimension().getWidth(), canvasDom.getDimension().getHeight())
            this.graphicItemHashMap = canvasDom.getGraphicItemHashMap()
            let graphicItemArray: JArray[JObject] = this.graphicItemHashMap.keySet().toArray()
            let size: int32 = graphicItemArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var graphicItemTreeNode: MutableTreeNode = MutableTreeNode(JObject(graphicItemArray[index]))
                    this.canvasTreeNode.add(graphicItemTreeNode)
            this.repaint()
            this.setAngle(canvasDom.getAngle())
            this.workAreaJTreeJPanel.updateTree()
            this.workAreaJTreeJPanel.expand()
            this.workAreaJTreeJPanel.repaint()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LOGGING.contains(LOGGING.GRAPHICSCREATION):
                this.guiLog.put("Constructor Error", this, "contructor", e)

proc newCanvasJPanel*(workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, canvasDom: CanvasDom): CanvasJPanel =
    result = jnewNamed(CanvasJPanel(), "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel")
    initCanvasJPanel(result, workAreaJTreeJPanel, dimension, canvasDom)

method initMyComponents*(this: CanvasJPanel) =
        this.frameLabel = newCanvasTreeLabel(jstr("FrameLabel") & jstr(CanvasJPanel.frame.toString()))
        this.canvasTreeNode = newDefaultMutableTreeNode(this.frameLabel)
        CanvasJPanel.frame = CanvasJPanel.frame +% 1
        this.workAreaJTreeJPanel.add(this.getTreeNode())
        this.graphicItemHashMap = StdUtil.getInstance().createHashMap()
        this.grid.grid = PointFactory.getInstance().createXY(0, 0)
        this.setCanvasDimension(newIntegerDimension(0, 0))
        this.selectedTool = nil
        this.addKeyListener(this)
        this.addMouseListener(this)
        this.addMouseMotionListener(this)
        MyGraphicItemEventService.addListener(this)

method getTreeNode*(this: CanvasJPanel): MutableTreeNode {.discardable.} =
        return this.canvasTreeNode

method initComponents*(this: CanvasJPanel) =
        this.setLayout(newGridLayout(1, 1))

method setCanvasSize*(this: CanvasJPanel, x: int32, y: int32) =
        this.grid.isGridPossible = true
        if x <= 0:
            this.grid.isGridPossible = false
            raise newGraphicsException(jstr("X Size Error: ") & jstr(x), this, "setWorkAreaSize")
        if y <= 0:
            this.grid.isGridPossible = false
            raise newGraphicsException(jstr("Y Size Error: ") & jstr(y), this, "setWorkAreaSize")
        if x > this.getWidth():
            this.grid.isGridPossible = false
        if y > this.getHeight():
            this.grid.isGridPossible = false
        this.setCanvasDimension(newIntegerDimension(x, y))
        this.grid.isChanged = true

method setGrid*(this: CanvasJPanel, point: GPoint) =
        this.setGrid(point.getX(), point.getY())

method setGrid*(this: CanvasJPanel, xSize: int32, ySize: int32) =
        try:
            if xSize >= this.getCanvasDimension().getWidth() div 2 or xSize < 1:
                raise newGraphicsException(jstr(jstr(jstr("X Size Error: ") & jstr(xSize)) & jstr(" WorkArea X: ")) & jstr(this.getCanvasDimension().getWidth()), this, "setGrid")
            if ySize >= this.getCanvasDimension().getHeight() div 2 or ySize < 1:
                raise newGraphicsException(jstr(jstr(jstr("Y Size Error") & jstr(ySize)) & jstr(" WorkArea Y: ")) & jstr(this.getCanvasDimension().getHeight()), this, "setGrid")
            this.grid.grid = PointFactory.getInstance().createXY(xSize, ySize)
            this.grid.isChanged = true
        except CatchableError as jcaught:
            discard

method setDefaultGrid*(this: CanvasJPanel) =
        var xPixelsPerWorkAreaPixel: int32 = this.getWidth() div this.getCanvasDimension().getWidth()
        var yPixelsPerWorkAreaPixel: int32 = this.getHeight() div this.getCanvasDimension().getHeight()
        this.setGrid(1, 1)
        this.grid.isChanged = true

method getAngle*(this: CanvasJPanel): float64 {.discardable.} =
        return this.angle

method setAngle*(this: CanvasJPanel, angle: float64) =
        this.angle = angle

method addAngle*(this: CanvasJPanel, angle: float64) =
        this.setAngle(this.angle + angle)

method explodeAll*(this: CanvasJPanel) =
        var newPoints: BasicArrayList = newBasicArrayListD()
        let graphicItemArray: JArray[JObject] = this.getGraphicItemHashMap().keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var graphicItemNode: MutableTreeNode = MutableTreeNode(JObject(graphicItemArray[index]))
                var graphicItem: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(graphicItemNode)))
                if graphicItem.getName() == LinesGraphicItem.getStaticName():
                    while graphicItem.getPointsInterface().getSize() > 2:
                        var newGraphicItem: GraphicItemInterface = GraphicItemFactory.getInstance().getInstance(graphicItem.getName()).getInstance(this)
                        var pointOne: GPoint = GPoint.getInstance(graphicItem.removePoint())
                        var pointTwo: GPoint = GPoint.getInstance(graphicItem.removePoint())
                        if (not jIsNil(pointOne)) and (not jIsNil(pointTwo)):
                            newGraphicItem.addPoint(pointOne)
                            newGraphicItem.addPoint(pointTwo)
                        newPoints.add(newGraphicItem)
        let size2: int32 = newPoints.size()
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                var newGraphicItem: GraphicItemInterface = GraphicItemInterface(JObject(newPoints.get(index)))
                this.canvasTreeNode.add(newGraphicItem.getTreeNode())
                this.getGraphicItemHashMap().put(newGraphicItem.getTreeNode(), newGraphicItem)
        this.workAreaJTreeJPanel.updateTree()
        this.workAreaJTreeJPanel.expand()
        this.workAreaJTreeJPanel.repaint()

method explode*(this: CanvasJPanel, howMuch: int32, explosionType: int32) =
        let graphicItemArray: JArray[JObject] = this.getGraphicItemHashMap().keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(graphicItemArray[index])))
                var basicArrayList: BasicArrayList = VectorExplosionGenerator.getInstance().createList(item.getPointsInterface().getPoints(), howMuch, VectorExplosionGenerator.getInstance().RANDOM)
                var newPoints: Points = newPoints()
                newPoints.addPoints(basicArrayList)
                item.setPointsInterface(newPoints)
                var angleDelta: int32 = RandomRotationFactory.getInstance().getNextRandomAngle(howMuch)
                item.setAngle(float64(angleDelta))
        this.repaint()

method mirror*(this: CanvasJPanel) =
        var width: int32 = this.getCanvasDimension().getWidth()
        let graphicItemArray: JArray[JObject] = this.getGraphicItemHashMap().keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(graphicItemArray[index])))
                var basicArrayList: BasicArrayList = VectorMirrorGenerator.getInstance().getInstance(item.getPointsInterface().getPoints(), width)
                var newPoints: Points = newPoints()
                newPoints.addPoints(basicArrayList)
                item.setPointsInterface(newPoints)
        this.repaint()

method center*(this: CanvasJPanel) =
        newVectorCenterGenerator().transform(this.getGraphicItemHashMap())
        this.repaint()

method setNewTool*(this: CanvasJPanel) =
        try:
            StatusFactory.getInstance().setStatus("Tool Selected")
            this.selectedTool = ToolFactory.getInstance().getSelectedToolFactory().getInstance(this)
            var newNode: MutableTreeNode = this.selectedTool.getTreeNode()
            this.getGraphicItemHashMap().put(newNode, this.selectedTool)
            this.canvasTreeNode.add(newNode)
            if (jIsNil(this.getSelectedTool())):
                raise newGraphicsException("No Tool Selected", this, "setSelectedTool")
        except CatchableError as jcaught:
            discard

method duplicateGraphicItem*(this: CanvasJPanel, graphicItem: GraphicItemInterface) =
        var graphicItemClone: GraphicItemInterface = graphicItem.duplicate()
        this.getGraphicItemHashMap().put(graphicItemClone.getTreeNode(), graphicItemClone)
        this.canvasTreeNode.add(graphicItemClone.getTreeNode())

method duplicateGraphicItemHashMap*(this: CanvasJPanel, hashMap: HashMap) =
        let mutableTreeNodeArray: JArray[JObject] = hashMap.keySet().toArray()
        let size: int32 = mutableTreeNodeArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var treeNode: MutableTreeNode = MutableTreeNode(JObject(mutableTreeNodeArray[index]))
                var graphicItem: GraphicItemInterface = GraphicItemInterface(JObject(hashMap.get(treeNode)))
                this.duplicateGraphicItem(graphicItem)

method getGraphicItemHashMap*(this: CanvasJPanel): HashMap {.discardable.} =
        return this.graphicItemHashMap

method getXPixelsPerWorkAreaPixel*(this: CanvasJPanel): int32 {.discardable.} =
        var x: int32 = this.getGrid().grid.getX() *% (this.getWidth() -% 10) div this.getCanvasDimension().getWidth()
        if this.getGrid().getZoom() == 1:
            return 1
        else:
            return x

method getYPixelsPerWorkAreaPixel*(this: CanvasJPanel): int32 {.discardable.} =
        var y: int32 = this.getGrid().grid.getY() *% (this.getHeight() -% 10) div this.getCanvasDimension().getHeight()
        if this.getGrid().getZoom() == 1:
            return 1
        else:
            return y

method getSelectedTool*(this: CanvasJPanel): GraphicItemInterface {.discardable.} =
        return this.selectedTool

method drawItems*(this: CanvasJPanel, graphics: Graphics) =
        var angleDouble: float64 = this.angle
        let graphicItemArray: JArray[JObject] = this.getGraphicItemHashMap().keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(graphicItemArray[index])))
                item.paint(graphics, angleDouble, this.getCanvasDimension(), this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())

method drawGrid*(this: CanvasJPanel, graphics: Graphics) =
        var xAdjust: int32 = (this.getWidth() mod this.getXPixelsPerWorkAreaPixel()) div 2
        var yAdjust: int32 = (this.getHeight() mod this.getYPixelsPerWorkAreaPixel()) div 2
        var xLeft: int32 = xAdjust
        var yUpper: int32 = yAdjust
        var xRight: int32 = this.getWidth() -% xAdjust
        var yLower: int32 = this.getHeight() -% yAdjust
        graphics.setColor(CanvasJPanel.gridColor)
        block:
            var value: int32 = yAdjust
            while value <= this.getHeight() -% yAdjust:
                defer: value = value +% this.getYPixelsPerWorkAreaPixel()
                graphics.drawLine(xLeft, value, xRight, value)
        block:
            var value: int32 = xAdjust
            while value <= this.getWidth() -% xAdjust:
                defer: value = value +% this.getYPixelsPerWorkAreaPixel()
                graphics.drawLine(value, yUpper, value, yLower)

method paint*(this: CanvasJPanel, graphics: Graphics) =
        try:
            if this.getGrid().isChanged:
                graphics.setColor(CanvasJPanel.backgroundColor)
                graphics.fillRect(0, 0, this.getWidth(), this.getHeight())
                if this.getGrid().getZoom() > 2 and this.getGrid().isGridOn and this.getGrid().isGridPossible:
                    this.setDefaultGrid()
                    this.drawGrid(graphics)
                this.drawItems(graphics)
                graphics.drawString(this.getAngle().toString(), this.getWidth() -% 75, this.getHeight() -% 15)
                this.grid.isChanged = false
        except CatchableError as jcaught:
            discard

method repaint*(this: CanvasJPanel) =
        if (not jIsNil(this.grid)):
            this.grid.isChanged = true
        jSuperStatement(procCall(JPanel(this).repaint()))

method toDom*(this: CanvasJPanel): Node {.discardable.} =
        return newCanvasDom(this).toDom()

method changed*(this: CanvasJPanel) =
        this.grid.isChanged = true

method mouseClicked*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(jstr(MouseStrings.getInstance().MOUSE_CLICKED_LABEL) & jstr(this.logMouseEvent(mouseEvent)))
        if (not jIsNil(this.getSelectedTool())) and this.getSelectedTool().isActive():
            var graphicItem: GraphicItemInterface = this.getSelectedTool()
            graphicItem.mouseClicked(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
            discard
        else:
            this.setNewTool()
            var graphicItem: GraphicItemInterface = this.getSelectedTool()
            if (not jIsNil(graphicItem)):
                graphicItem.mouseClicked(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
        this.grid.isChanged = true
        this.repaint()
        this.workAreaJTreeJPanel.updateTree()
        this.workAreaJTreeJPanel.expand()
        this.workAreaJTreeJPanel.repaint()

method mouseEntered*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(this.logMouseEvent(mouseEvent))

method mouseExited*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(this.logMouseEvent(mouseEvent))

method mousePressed*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(jstr(MouseStrings.getInstance().MOUSE_PRESSED_LABEL) & jstr(this.logMouseEvent(mouseEvent)))
        if (not jIsNil(this.getSelectedTool())):
            var graphicItem: GraphicItemInterface = this.getSelectedTool()
            graphicItem.mousePressed(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
        this.requestFocus()
        this.grid.isChanged = true
        this.repaint()

method mouseReleased*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(jstr(MouseStrings.getInstance().MOUSE_RELEASED_LABEL) & jstr(this.logMouseEvent(mouseEvent)))
        var graphicItem: GraphicItemInterface = this.getSelectedTool()
        if (not jIsNil(graphicItem)):
            graphicItem.mouseReleased(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
        this.requestFocus()
        this.grid.isChanged = true
        this.repaint()

method mouseDragged*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(jstr(MouseStrings.getInstance().MOUSE_DRAGGED_LABEL) & jstr(this.logMouseEvent(mouseEvent)))
        var graphicItem: GraphicItemInterface = this.getSelectedTool()
        if (not jIsNil(graphicItem)):
            graphicItem.mouseDragged(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
        this.requestFocus()
        this.grid.isChanged = true
        this.repaint()

method mouseMoved*(this: CanvasJPanel, mouseEvent: MouseEvent) =
        StatusFactory.getInstance().setStatusNoLog(jstr(MouseStrings.getInstance().MOUSE_MOVED_LABEL) & jstr(this.logMouseEvent(mouseEvent)))
        if (not jIsNil(this.getSelectedTool())) and this.getSelectedTool().isActive():
            var graphicItem: GraphicItemInterface = this.getSelectedTool()
            graphicItem.mouseMoved(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel())
        this.requestFocus()
        this.grid.isChanged = true
        this.repaint()

method logMouseEvent*(this: CanvasJPanel, mouseEvent: MouseEvent): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(PositionStrings.getInstance().X_LABEL)
        stringBuffer.appendint(mouseEvent.getX() div this.getXPixelsPerWorkAreaPixel())
        stringBuffer.append(CommonSeps.getInstance().SPACE)
        stringBuffer.append(PositionStrings.getInstance().Y_LABEL)
        stringBuffer.appendint(mouseEvent.getY() div this.getYPixelsPerWorkAreaPixel())
        return stringBuffer.toString()

method keyPressed*(this: CanvasJPanel, keyEvent: KeyEvent) =
        StatusFactory.getInstance().setStatus("Key Pressed")
        try:
            let graphicItemArray: JArray[JObject] = this.graphicItemHashMap.keySet().toArray()
            let size: int32 = graphicItemArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var graphicItemInterface: GraphicItemInterface = GraphicItemInterface(JObject(this.graphicItemHashMap.get(graphicItemArray[index])))
                    var keyCode: int32 = keyEvent.getKeyCode()
                    if graphicItemInterface.isActive():
                        if keyCode == keyEvent.VK_UP:
                            graphicItemInterface.translate(0, -1)
                            discard
                        elif keyCode == keyEvent.VK_DOWN:
                            graphicItemInterface.translate(0, 1)
                            discard
                        elif keyCode == keyEvent.VK_LEFT:
                            graphicItemInterface.translate(-1, 0)
                            discard
                        elif keyCode == keyEvent.VK_RIGHT:
                            graphicItemInterface.translate(1, 0)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e)
        if (not jIsNil(this.getSelectedTool())) and this.getSelectedTool().isActive():
            StatusFactory.getInstance().setStatus("Key Pressed for Tool")
            var graphicItem: GraphicItemInterface = this.getSelectedTool()
            graphicItem.keyPressed(keyEvent)
            discard
        else:
            this.setNewTool()
        this.grid.isChanged = true
        this.repaint()

method keyReleased*(this: CanvasJPanel, keyEvent: KeyEvent) =
        discard

method keyTyped*(this: CanvasJPanel, keyEvent: KeyEvent) =
        discard

method delete*(this: CanvasJPanel, evt: MyGraphicItemEvent) =
        this.getGraphicItemHashMap().remove(evt.getTreeNode())
        this.workAreaJTreeJPanel.updateTree()
        this.workAreaJTreeJPanel.expand()
        this.workAreaJTreeJPanel.repaint()

method deselect*(this: CanvasJPanel, evt: MyGraphicItemEvent) =
        var graphicItemInterface: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(evt.getTreeNode())))
        if (not jIsNil(graphicItemInterface)):
            graphicItemInterface.setColor(Color.WHITE)
            graphicItemInterface.deactivate()
            this.workAreaJTreeJPanel.repaint()

method highlight*(this: CanvasJPanel, evt: MyGraphicItemEvent) =
        var graphicItemInterface: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(evt.getTreeNode())))
        if (not jIsNil(graphicItemInterface)):
            graphicItemInterface.setColor(Color.YELLOW)
            graphicItemInterface.activate()
            this.workAreaJTreeJPanel.repaint()

method duplicate*(this: CanvasJPanel): CanvasJPanel {.discardable.} =
        var newCanvasJPanel: CanvasJPanel = newCanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), this.getCanvasDimension().getWidth(), this.getCanvasDimension().getHeight())
        newCanvasJPanel.setGrid(this.getGrid().getGrid())
        newCanvasJPanel.setAngle(this.getAngle())
        newCanvasJPanel.duplicateGraphicItemHashMap(this.getGraphicItemHashMap())
        this.workAreaJTreeJPanel.updateTree()
        this.workAreaJTreeJPanel.expand()
        this.workAreaJTreeJPanel.repaint()
        return newCanvasJPanel

method duplicate*(this: CanvasJPanel, event: MyGraphicItemEvent) =
        var treeNode: MutableTreeNode = event.getTreeNode()
        var graphicItem: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(treeNode)))
        if (not jIsNil(graphicItem)):
            this.duplicateGraphicItem(graphicItem)
            this.workAreaJTreeJPanel.updateTree()
            this.workAreaJTreeJPanel.expand()
            this.workAreaJTreeJPanel.repaint()

method rotate*(this: CanvasJPanel, event: MyGraphicItemEvent) =
        var treeNode: MutableTreeNode = event.getTreeNode()
        var graphicItem: GraphicItemInterface = GraphicItemInterface(JObject(this.getGraphicItemHashMap().get(treeNode)))
        if (not jIsNil(graphicItem)):
            graphicItem.addAngle(event.getAngle())

method getCanvasDimension*(this: CanvasJPanel): IntegerDimension {.discardable.} =
        return this.canvasDimension

method setCanvasDimension*(this: CanvasJPanel, canvasDimension: IntegerDimension) =
        this.canvasDimension = canvasDimension

method getGrid*(this: CanvasJPanel): Grid {.discardable.} =
        return this.grid

when defined(jStaticCheck):
    proc jStaticCheckCanvasJPanel() {.used.} =
        discard CanvasJPanel.gridColor
        discard CanvasJPanel.backgroundColor


when defined(jClinits):
    proc jclinitCanvasJPanel*() =
        discard CanvasJPanel.gridColor
        discard CanvasJPanel.backgroundColor


when declared(newCanvasJPanelHook4):
    newCanvasJPanelHook4 = proc (workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, x: int32, y: int32): JPanel = newCanvasJPanel(workAreaJTreeJPanel, dimension, x, y)

when declared(newCanvasJPanelHook3):
    newCanvasJPanelHook3 = proc (workAreaJTreeJPanel: WorkAreaJTreeJPanel, dimension: Dimension, canvasDom: CanvasDom): JPanel = newCanvasJPanel(workAreaJTreeJPanel, dimension, canvasDom)

