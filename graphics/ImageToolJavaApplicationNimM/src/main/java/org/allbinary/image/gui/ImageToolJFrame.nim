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
import java/lang/Short as ShortModule
export ShortModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule
import java/util/Arrays as ArraysModule
export ArraysModule
import java/util/Comparator as ComparatorModule
export ComparatorModule
import org/allbinary/gui/dialog/FileJDialog as FileJDialogModule
export FileJDialogModule
import org/allbinary/gui/dialog/FileJDialogListenerInterface as FileJDialogListenerInterfaceModule
export FileJDialogListenerInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessorInputCompositeInterface as ImageProcessorInputCompositeInterfaceModule
export ImageProcessorInputCompositeInterfaceModule
import org/allbinary/media/image/analysis/ColorRangeInterface as ColorRangeInterfaceModule
export ColorRangeInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/GridLayout as GridLayoutModule
export GridLayoutModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_1 as ImageToolJFrame_Anon_initComponents_1Module
export ImageToolJFrame_Anon_initComponents_1Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_2 as ImageToolJFrame_Anon_initComponents_2Module
export ImageToolJFrame_Anon_initComponents_2Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_3 as ImageToolJFrame_Anon_initComponents_3Module
export ImageToolJFrame_Anon_initComponents_3Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_4 as ImageToolJFrame_Anon_initComponents_4Module
export ImageToolJFrame_Anon_initComponents_4Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_5 as ImageToolJFrame_Anon_initComponents_5Module
export ImageToolJFrame_Anon_initComponents_5Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_6 as ImageToolJFrame_Anon_initComponents_6Module
export ImageToolJFrame_Anon_initComponents_6Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_7 as ImageToolJFrame_Anon_initComponents_7Module
export ImageToolJFrame_Anon_initComponents_7Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_8 as ImageToolJFrame_Anon_initComponents_8Module
export ImageToolJFrame_Anon_initComponents_8Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_9 as ImageToolJFrame_Anon_initComponents_9Module
export ImageToolJFrame_Anon_initComponents_9Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_10 as ImageToolJFrame_Anon_initComponents_10Module
export ImageToolJFrame_Anon_initComponents_10Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_11 as ImageToolJFrame_Anon_initComponents_11Module
export ImageToolJFrame_Anon_initComponents_11Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_12 as ImageToolJFrame_Anon_initComponents_12Module
export ImageToolJFrame_Anon_initComponents_12Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_13 as ImageToolJFrame_Anon_initComponents_13Module
export ImageToolJFrame_Anon_initComponents_13Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_initComponents_14 as ImageToolJFrame_Anon_initComponents_14Module
export ImageToolJFrame_Anon_initComponents_14Module
import org/allbinary/image/gui/ImageToolJFrame_Anon_onFiles_1 as ImageToolJFrame_Anon_onFiles_1Module
export ImageToolJFrame_Anon_onFiles_1Module

type
    ImageToolJFrame* = ref object of JFrame
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        fileJDialog*: FileJDialog
        imageProcessorInput*: ImageProcessorInput
        analysisActionJDialog*: JDialog
        analyzeJMenuItem*: JMenuItem
        blueJLabel*: JLabel
        colorRangeJLabel*: JLabel
        createStripImageJMenuItem*: JMenuItem
        fileJMenu*: JMenu
        generateSpriteSplitterMenuItem*: JMenuItem
        generateRotationMenuItem*: JMenuItem
        generateMirrorSpriteMenuItem*: JMenuItem
        generateRotationSpriteJMenuItem*: JMenuItem
        greenJLabel*: JLabel
        jPanel1*: JPanel
        mainJMenuBar*: JMenuBar
        maxBlueJTextField*: JTextField
        maxGreenJTextField*: JTextField
        maxJLabel*: JLabel
        maxRedJTextField*: JTextField
        minBlueJTextField*: JTextField
        minGreenJTextField*: JTextField
        minJLabel*: JLabel
        minRedJTextField*: JTextField
        mirrorJMenuItem*: JMenuItem
        okJButton*: JButton
        openImageJMenuItem*: JMenuItem
        processingJMenu*: JMenu
        redJLabel*: JLabel
        scaleImagesJMenuItem*: JMenuItem
        canvasImagesJMenuItem*: JMenuItem
        createIconImagesJMenuItem*: JMenuItem
        titleJLabel*: JLabel

converter jAsFileJDialogListenerInterface*(value: ImageToolJFrame): FileJDialogListenerInterface = cast[FileJDialogListenerInterface](value)
proc newImageToolJFrame*(): ImageToolJFrame
proc initImageToolJFrame*(this: ImageToolJFrame)
method initComponents*(this: ImageToolJFrame)
method createStripImageJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method okJButtonActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method processingJMenuActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method openImageJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method onFiles*(this: ImageToolJFrame, files: JArray[JFile])
method fileJMenuActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method analyzeJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method generateRotationSpriteJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method generateSpriteSplitterMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method generateRotationMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method scaleImagesJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method createIconsJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method canvasImagesJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method generateMirrorSpriteMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method mirrorJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent)
method getColorRangeInterface*(this: ImageToolJFrame): ColorRangeInterface {.discardable.}
method getMaxBlueJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMaxBlueJTextField*(this: ImageToolJFrame, maxBlueJTextField: JTextField)
method getMaxGreenJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMaxGreenJTextField*(this: ImageToolJFrame, maxGreenJTextField: JTextField)
method getMaxRedJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMaxRedJTextField*(this: ImageToolJFrame, maxRedJTextField: JTextField)
method getMinBlueJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMinBlueJTextField*(this: ImageToolJFrame, minBlueJTextField: JTextField)
method getMinGreenJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMinGreenJTextField*(this: ImageToolJFrame, minGreenJTextField: JTextField)
method getMinRedJTextField*(this: ImageToolJFrame): JTextField {.discardable.}
method setMinRedJTextField*(this: ImageToolJFrame, minRedJTextField: JTextField)

import org/allbinary/media/image/analysis/ColorRange as ColorRangeModule
export ColorRangeModule
import org/allbinary/media/image/analysis/ImageAnalysis as ImageAnalysisModule
export ImageAnalysisModule
import org/allbinary/media/image/analysis/ImageAnalysisResults as ImageAnalysisResultsModule
export ImageAnalysisResultsModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/jdesktop/layout/GroupLayout as GroupLayoutQualifiedModule
import org/allbinary/image/gui/ImageUnifierJPanel as ImageUnifierJPanelModule
export ImageUnifierJPanelModule
import org/allbinary/image/gui/ImageAnalysisResultsJPanel as ImageAnalysisResultsJPanelModule
export ImageAnalysisResultsJPanelModule
import org/allbinary/image/gui/RotationSpriteImageJPanel as RotationSpriteImageJPanelModule
export RotationSpriteImageJPanelModule
import org/allbinary/image/gui/SpriteSplitterImageJPanel as SpriteSplitterImageJPanelModule
export SpriteSplitterImageJPanelModule
import org/allbinary/image/gui/RotationImageJPanel as RotationImageJPanelModule
export RotationImageJPanelModule
import org/allbinary/image/gui/ResizeImageJPanel as ResizeImageJPanelModule
export ResizeImageJPanelModule
import org/allbinary/image/gui/CreateIconImagesJPanel as CreateIconImagesJPanelModule
export CreateIconImagesJPanelModule
import org/allbinary/image/gui/CanvasImageJPanel as CanvasImageJPanelModule
export CanvasImageJPanelModule
import org/allbinary/image/gui/MirrorSpriteImageJPanel as MirrorSpriteImageJPanelModule
export MirrorSpriteImageJPanelModule
import org/allbinary/image/gui/MirrorImageJPanel as MirrorImageJPanelModule
export MirrorImageJPanelModule

var ImageToolJFrame_imageProcessorInputCompositeInterfaceValue: ImageProcessorInputCompositeInterface
var ImageToolJFrame_imageProcessorInputCompositeInterfaceSet = false
var ImageToolJFrame_imageProcessorInputCompositeInterfaceFailed = false
proc imageProcessorInputCompositeInterface*(t: typedesc[ImageToolJFrame]): ImageProcessorInputCompositeInterface =
    if not ImageToolJFrame_imageProcessorInputCompositeInterfaceSet:
        ImageToolJFrame_imageProcessorInputCompositeInterfaceSet = true
        try:
            ImageToolJFrame_imageProcessorInputCompositeInterfaceValue = nil
        except JException:
            ImageToolJFrame_imageProcessorInputCompositeInterfaceFailed = true
            raise
    elif ImageToolJFrame_imageProcessorInputCompositeInterfaceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageToolJFrame")
    ImageToolJFrame_imageProcessorInputCompositeInterfaceValue
proc `imageProcessorInputCompositeInterface=`*(t: typedesc[ImageToolJFrame], value: ImageProcessorInputCompositeInterface) =
    ImageToolJFrame_imageProcessorInputCompositeInterfaceSet = true
    ImageToolJFrame_imageProcessorInputCompositeInterfaceValue = value


# Java field initializers run after the base initializer
proc initFieldsImageToolJFrame(this: ImageToolJFrame) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initImageToolJFrame*(this: ImageToolJFrame) =
        when declared(initJFrame): initJFrame(this)
        this.initFieldsImageToolJFrame()
        this.initComponents()
        let commonPhoneStrings: CommonPhoneStrings = CommonPhoneStrings.getInstance()
        this.setSize(640, 480)
        this.getMaxRedJTextField().setText("255")
        this.getMaxGreenJTextField().setText("255")
        this.getMaxBlueJTextField().setText("255")
        this.getMinRedJTextField().setText(commonPhoneStrings.ZERO)
        this.getMinGreenJTextField().setText(commonPhoneStrings.ZERO)
        this.getMinBlueJTextField().setText(commonPhoneStrings.ZERO)
        this.fileJDialog = newFileJDialog()
        this.fileJDialog.addFinishedListener(this)

proc newImageToolJFrame*(): ImageToolJFrame =
    result = jnewNamed(ImageToolJFrame(), "org.allbinary.image.gui.ImageToolJFrame")
    initImageToolJFrame(result)

method initComponents*(this: ImageToolJFrame) =
        this.analysisActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.colorRangeJLabel = newJLabel()
        this.redJLabel = newJLabel()
        this.minJLabel = newJLabel()
        this.maxJLabel = newJLabel()
        this.greenJLabel = newJLabel()
        this.blueJLabel = newJLabel()
        this.minRedJTextField = newJTextField()
        this.maxRedJTextField = newJTextField()
        this.maxGreenJTextField = newJTextField()
        this.minBlueJTextField = newJTextField()
        this.maxBlueJTextField = newJTextField()
        this.okJButton = newJButton()
        this.minGreenJTextField = newJTextField()
        this.jPanel1 = newJPanel()
        this.mainJMenuBar = newJMenuBar()
        this.fileJMenu = newJMenu()
        this.openImageJMenuItem = newJMenuItem()
        this.processingJMenu = newJMenu()
        this.analyzeJMenuItem = newJMenuItem()
        this.generateSpriteSplitterMenuItem = newJMenuItem()
        this.generateRotationMenuItem = newJMenuItem()
        this.generateMirrorSpriteMenuItem = newJMenuItem()
        this.generateRotationSpriteJMenuItem = newJMenuItem()
        this.createStripImageJMenuItem = newJMenuItem()
        this.mirrorJMenuItem = newJMenuItem()
        this.scaleImagesJMenuItem = newJMenuItem()
        this.canvasImagesJMenuItem = newJMenuItem()
        this.createIconImagesJMenuItem = newJMenuItem()
        this.analysisActionJDialog.setMinimumSize(newDimension(350, 250))
        this.titleJLabel.setText("              Color At Action Options            ")
        this.colorRangeJLabel.setText("Color Range")
        this.redJLabel.setText("Red:")
        this.minJLabel.setText("Minimum")
        this.maxJLabel.setText("Maximum")
        this.greenJLabel.setText("Green:")
        this.blueJLabel.setText("Blue:")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newImageToolJFrame_Anon_initComponents_1(this))
        var analysisActionJDialogLayout: GroupLayout = newGroupLayout(this.analysisActionJDialog.getContentPane())
        this.analysisActionJDialog.getContentPane().setLayout(analysisActionJDialogLayout)
        analysisActionJDialogLayout.setHorizontalGroup(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().addContainerGap().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.blueJLabel).add(this.greenJLabel).add(this.redJLabel).add(this.colorRangeJLabel)).add(29, 29, 29).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, this.minJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, Short.MAX_VALUE).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING, false).add(org.jdesktop.layout.GroupLayout.LEADING, this.minBlueJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, this.minGreenJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, this.minRedJTextField, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, Short.MAX_VALUE).add(org.jdesktop.layout.GroupLayout.LEADING, this.okJButton))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING, false).add(org.jdesktop.layout.GroupLayout.LEADING, this.maxRedJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(1, 1, 1).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.maxBlueJTextField).add(this.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED, 17, Short.MAX_VALUE)).add(org.jdesktop.layout.GroupLayout.LEADING, this.maxJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, Short.MAX_VALUE)).addContainerGap()).add(org.jdesktop.layout.GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).add(25, 25, 25)))))
        analysisActionJDialogLayout.setVerticalGroup(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minJLabel).add(this.colorRangeJLabel).add(this.maxJLabel)).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.redJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.greenJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.blueJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add(16, 16, 16).add(this.okJButton).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        this.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE)
        this.getContentPane().setLayout(newGridLayout(1, 0))
        this.jPanel1.setLayout(newGridLayout(1, 0))
        this.getContentPane().add(this.jPanel1)
        this.fileJMenu.setText("File")
        this.fileJMenu.addActionListener(newImageToolJFrame_Anon_initComponents_2(this))
        this.openImageJMenuItem.setText("Open")
        this.openImageJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_3(this))
        this.fileJMenu.add(this.openImageJMenuItem)
        this.mainJMenuBar.add(this.fileJMenu)
        this.processingJMenu.setText("Processing")
        this.processingJMenu.addActionListener(newImageToolJFrame_Anon_initComponents_4(this))
        this.analyzeJMenuItem.setText("Image Analyze")
        this.analyzeJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_5(this))
        this.processingJMenu.add(this.analyzeJMenuItem)
        this.generateMirrorSpriteMenuItem.setText("Mirror Sprite Generator")
        this.generateMirrorSpriteMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_6(this))
        this.processingJMenu.add(this.generateMirrorSpriteMenuItem)
        this.generateRotationSpriteJMenuItem.setText("Rotation Sprite Generator")
        this.generateRotationSpriteJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_7(this))
        this.processingJMenu.add(this.generateRotationSpriteJMenuItem)
        this.generateSpriteSplitterMenuItem.setText("Sprite Splitter Generator")
        this.generateSpriteSplitterMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_8(this))
        this.processingJMenu.add(this.generateSpriteSplitterMenuItem)
        this.generateRotationMenuItem.setText("Rotate Image Generator")
        this.generateRotationMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_9(this))
        this.processingJMenu.add(this.generateRotationMenuItem)
        this.createStripImageJMenuItem.setText("Multi Image Unifier")
        this.createStripImageJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_10(this))
        this.processingJMenu.add(this.createStripImageJMenuItem)
        this.mirrorJMenuItem.setText("Mirror Image(s)")
        this.mirrorJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_11(this))
        this.processingJMenu.add(this.mirrorJMenuItem)
        this.scaleImagesJMenuItem.setText("Scale Image(s)")
        this.scaleImagesJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_12(this))
        this.processingJMenu.add(this.scaleImagesJMenuItem)
        this.canvasImagesJMenuItem.setText("Canvas Image(s)")
        this.canvasImagesJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_13(this))
        this.processingJMenu.add(this.canvasImagesJMenuItem)
        this.createIconImagesJMenuItem.setText("Create Icon Image(s)")
        this.createIconImagesJMenuItem.addActionListener(newImageToolJFrame_Anon_initComponents_14(this))
        this.processingJMenu.add(this.createIconImagesJMenuItem)
        this.mainJMenuBar.add(this.processingJMenu)
        this.setJMenuBar(this.mainJMenuBar)
        this.pack()

method createStripImageJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            var imageUnifierJPanel: ImageUnifierJPanel = newImageUnifierJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(imageUnifierJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "createStripImageJMenuItemActionPerformed", e)

method okJButtonActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "okJButtonActionPerformed")
            let imageAnalysisResultsArray: JArray[ImageAnalysisResults] = ImageAnalysis.getInstance().process(this.imageProcessorInput.getBufferedImageArray(), this.getColorRangeInterface())
            this.jPanel1.removeAll()
            this.jPanel1.add(newImageAnalysisResultsJPanel(imageAnalysisResultsArray))
            this.jPanel1.updateUI()
            this.analysisActionJDialog.setVisible(false)
            ImageToolJFrame.imageProcessorInputCompositeInterface = nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okJButtonActionPerformed", e)

method processingJMenuActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        discard

method openImageJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed")
            this.fileJDialog.setVisible(true)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "openImageJMenuItemActionPerformed", e)

method onFiles*(this: ImageToolJFrame, files: JArray[JFile]) =
        try:
            this.logUtil.putF(jstr(jstr("Reading ") & jstr(files.length)) & jstr(" files."), this, "onFiles")
            Arrays.sort(files, newImageToolJFrame_Anon_onFiles_1())
            let bufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](files.length, default(BufferedImage))
            block:
                var index: int32 = 0
                while index < files.length:
                    defer: index = index +% 1
                    bufferedImageArray[index] = ImageIO.read(files[index])
                    if (jIsNil(bufferedImageArray[index])):
                        raise newJException("Exception", jstr("Unable to read file: ") & jstr(files[index].getPath()))
            this.imageProcessorInput = newImageProcessorInput(files, bufferedImageArray)
            this.fileJDialog.setVisible(false)
            if (not jIsNil(ImageToolJFrame.imageProcessorInputCompositeInterface)):
                ImageToolJFrame.imageProcessorInputCompositeInterface.setImageProcessorInput(this.imageProcessorInput)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e)

method fileJMenuActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        discard

method analyzeJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "analyzeJMenuItemActionPerformed")
            this.analysisActionJDialog.setVisible(true)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "analyzeJMenuItemActionPerformed", e)

method generateRotationSpriteJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            var spriteImageJPanel: RotationSpriteImageJPanel = newRotationSpriteImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(spriteImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationSpriteJMenuItemActionPerformed", e)

method generateSpriteSplitterMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            var imageJPanel: SpriteSplitterImageJPanel = newSpriteSplitterImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(imageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e)

method generateRotationMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            var rotationImageJPanel: RotationImageJPanel = newRotationImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(rotationImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e)

method scaleImagesJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "scaleImagesJMenuItemActionPerformed")
            let resizeImageJPanel: ResizeImageJPanel = newResizeImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(resizeImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e)

method createIconsJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "createIconsJMenuItemActionPerformed")
            let createIconImagesJPanel: CreateIconImagesJPanel = newCreateIconImagesJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(createIconImagesJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e)

method canvasImagesJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "canvasImagesJMenuItemActionPerformed")
            let resizeImageJPanel: CanvasImageJPanel = newCanvasImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(resizeImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e)

method generateMirrorSpriteMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "generateMirrorSpriteJMenuItemActionPerformed")
            var spriteImageJPanel: MirrorSpriteImageJPanel = newMirrorSpriteImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(spriteImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorSpriteJMenuItemActionPerformed", e)

method mirrorJMenuItemActionPerformed*(this: ImageToolJFrame, evt: ActionEvent) =
        try:
            this.logUtil.putF("Starting", this, "generateMirrorJMenuItemActionPerformed")
            var mirrorImageJPanel: MirrorImageJPanel = newMirrorImageJPanel(this.imageProcessorInput)
            this.jPanel1.removeAll()
            this.jPanel1.add(mirrorImageJPanel)
            this.jPanel1.updateUI()
            ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorJMenuItemActionPerformed", e)

method getColorRangeInterface*(this: ImageToolJFrame): ColorRangeInterface {.discardable.} =
        var colorRangeInterface: ColorRangeInterface = ColorRangeInterface(JObject(newColorRange()))
        colorRangeInterface.setMinRed(this.getMinRedJTextField().getText().intValue())
        colorRangeInterface.setMaxRed(this.getMaxRedJTextField().getText().intValue())
        colorRangeInterface.setMinGreen(this.getMinGreenJTextField().getText().intValue())
        colorRangeInterface.setMaxGreen(this.getMaxGreenJTextField().getText().intValue())
        colorRangeInterface.setMinBlue(this.getMinBlueJTextField().getText().intValue())
        colorRangeInterface.setMaxBlue(this.getMaxBlueJTextField().getText().intValue())
        return colorRangeInterface

method getMaxBlueJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.maxBlueJTextField

method setMaxBlueJTextField*(this: ImageToolJFrame, maxBlueJTextField: JTextField) =
        this.maxBlueJTextField = this.maxBlueJTextField

method getMaxGreenJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.maxGreenJTextField

method setMaxGreenJTextField*(this: ImageToolJFrame, maxGreenJTextField: JTextField) =
        this.maxGreenJTextField = this.maxGreenJTextField

method getMaxRedJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.maxRedJTextField

method setMaxRedJTextField*(this: ImageToolJFrame, maxRedJTextField: JTextField) =
        this.maxRedJTextField = this.maxRedJTextField

method getMinBlueJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.minBlueJTextField

method setMinBlueJTextField*(this: ImageToolJFrame, minBlueJTextField: JTextField) =
        this.minBlueJTextField = this.minBlueJTextField

method getMinGreenJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.minGreenJTextField

method setMinGreenJTextField*(this: ImageToolJFrame, minGreenJTextField: JTextField) =
        this.minGreenJTextField = this.minGreenJTextField

method getMinRedJTextField*(this: ImageToolJFrame): JTextField {.discardable.} =
        return this.minRedJTextField

method setMinRedJTextField*(this: ImageToolJFrame, minRedJTextField: JTextField) =
        this.minRedJTextField = this.minRedJTextField

when defined(jStaticCheck):
    proc jStaticCheckImageToolJFrame() {.used.} =
        discard ImageToolJFrame.imageProcessorInputCompositeInterface


when defined(jClinits):
    proc jclinitImageToolJFrame*() =
        discard ImageToolJFrame.imageProcessorInputCompositeInterface


when declared(newImageToolJFrameHook0):
    newImageToolJFrameHook0 = proc (): JFrame = newImageToolJFrame()

