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
import java/lang/Double as DoubleModule
export DoubleModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessorInputCompositeInterface as ImageProcessorInputCompositeInterfaceModule
export ImageProcessorInputCompositeInterfaceModule
import org/allbinary/media/image/ImageStrings as ImageStringsModule
export ImageStringsModule
import org/allbinary/media/image/ImageUnifierProperties as ImageUnifierPropertiesModule
export ImageUnifierPropertiesModule
import org/allbinary/media/image/ImagesRatioUtil as ImagesRatioUtilModule
export ImagesRatioUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import java/awt/event/KeyAdapter as KeyAdapterModule
export KeyAdapterModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import java/beans/PropertyChangeEvent as PropertyChangeEventModule
export PropertyChangeEventModule
import java/beans/PropertyChangeListener as PropertyChangeListenerModule
export PropertyChangeListenerModule
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_1 as ImageUnifierJPanel_Anon_initComponents_1Module
export ImageUnifierJPanel_Anon_initComponents_1Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_2 as ImageUnifierJPanel_Anon_initComponents_2Module
export ImageUnifierJPanel_Anon_initComponents_2Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_3 as ImageUnifierJPanel_Anon_initComponents_3Module
export ImageUnifierJPanel_Anon_initComponents_3Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_4 as ImageUnifierJPanel_Anon_initComponents_4Module
export ImageUnifierJPanel_Anon_initComponents_4Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_5 as ImageUnifierJPanel_Anon_initComponents_5Module
export ImageUnifierJPanel_Anon_initComponents_5Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_6 as ImageUnifierJPanel_Anon_initComponents_6Module
export ImageUnifierJPanel_Anon_initComponents_6Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_7 as ImageUnifierJPanel_Anon_initComponents_7Module
export ImageUnifierJPanel_Anon_initComponents_7Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_8 as ImageUnifierJPanel_Anon_initComponents_8Module
export ImageUnifierJPanel_Anon_initComponents_8Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_9 as ImageUnifierJPanel_Anon_initComponents_9Module
export ImageUnifierJPanel_Anon_initComponents_9Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_10 as ImageUnifierJPanel_Anon_initComponents_10Module
export ImageUnifierJPanel_Anon_initComponents_10Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_11 as ImageUnifierJPanel_Anon_initComponents_11Module
export ImageUnifierJPanel_Anon_initComponents_11Module
import org/allbinary/image/gui/ImageUnifierJPanel_Anon_initComponents_12 as ImageUnifierJPanel_Anon_initComponents_12Module
export ImageUnifierJPanel_Anon_initComponents_12Module
import org/allbinary/image/gui/ImageIconUnique as ImageIconUniqueModule
export ImageIconUniqueModule

type
    ImageUnifierJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageStrings*: ImageStrings
        imagesRatioUtil*: ImagesRatioUtil
        imageProcessorInput*: ImageProcessorInput
        icon*: JArray[ImageIconUnique]
        imageUnifierProperties*: ImageUnifierProperties
        jresult*: BufferedImage
        isImageFillIn*: bool
        avgRatioJTextField*: JTextField
        cellHeightJTextField*: JTextField
        cellRatioJTextField*: JTextField
        cellWidthJTextField*: JTextField
        columnsJTextField*: JTextField
        downJButton*: JButton
        fudgeItJButton*: JButton
        imageJList*: JList
        jButton1*: JButton
        jButton2*: JButton
        jButtonOrder*: JButton
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jLabel4*: JLabel
        jLabel5*: JLabel
        jLabel6*: JLabel
        jPanel1*: JPanel
        jScrollPane1*: JScrollPane
        jScrollPane2*: JScrollPane
        rowsJTextField*: JTextField
        upJButton*: JButton

converter jAsImageProcessorInputCompositeInterface*(value: ImageUnifierJPanel): ImageProcessorInputCompositeInterface = cast[ImageProcessorInputCompositeInterface](value)
proc newImageUnifierJPanel*(imageProcessorInput: ImageProcessorInput): ImageUnifierJPanel
proc initImageUnifierJPanel*(this: ImageUnifierJPanel, imageProcessorInput: ImageProcessorInput)
method init*(this: ImageUnifierJPanel)
method updateImage*(this: ImageUnifierJPanel)
method updateImageWithFudgedImages*(this: ImageUnifierJPanel)
method updateImage*(this: ImageUnifierJPanel, tempBufferedImageArray: JArray[BufferedImage])
method updateOnPropertiesChange*(this: ImageUnifierJPanel)
method initComponents*(this: ImageUnifierJPanel)
method jButton2ActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method columnsJTextFieldKeyPressed*(this: ImageUnifierJPanel, evt: KeyEvent)
method columnsJTextFieldKeyTyped*(this: ImageUnifierJPanel, evt: KeyEvent)
method columnsJTextFieldPropertyChange*(this: ImageUnifierJPanel, evt: PropertyChangeEvent)
method fudgeItJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method cellHeightJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method cellWidthJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method columnsJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method rowsJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method jButton1ActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method downJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method upJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method jButtonOrderActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent)
method getImageProcessorInput*(this: ImageUnifierJPanel): ImageProcessorInput {.discardable.}
method setImageProcessorInput*(this: ImageUnifierJPanel, imageProcessorInput: ImageProcessorInput)

import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/image/ImagePersistanceUtil as ImagePersistanceUtilModule
export ImagePersistanceUtilModule
import org/allbinary/media/image/ImageUnifierCell as ImageUnifierCellModule
export ImageUnifierCellModule
import org/allbinary/media/image/ImageUnifierUtil as ImageUnifierUtilModule
export ImageUnifierUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/image/gui/DefaultListModel as DefaultListModelModule
export DefaultListModelModule
import org/allbinary/image/gui/ImageIcon as ImageIconModule
export ImageIconModule
import org/allbinary/image/gui/Icon as IconModule
export IconModule


# Java field initializers run after the base initializer
proc initFieldsImageUnifierJPanel(this: ImageUnifierJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageStrings = ImageStrings.getInstance()
    this.imagesRatioUtil = ImagesRatioUtil.getInstance()
    
    
    
    
    this.isImageFillIn = true
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initImageUnifierJPanel*(this: ImageUnifierJPanel, imageProcessorInput: ImageProcessorInput) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsImageUnifierJPanel()
        this.initComponents()
        this.setImageProcessorInput(imageProcessorInput)

proc newImageUnifierJPanel*(imageProcessorInput: ImageProcessorInput): ImageUnifierJPanel =
    result = jnewNamed(ImageUnifierJPanel(), "org.allbinary.image.gui.ImageUnifierJPanel")
    initImageUnifierJPanel(result, imageProcessorInput)

method init*(this: ImageUnifierJPanel) =
        try:
            let imageProcessorInput: ImageProcessorInput = this.getImageProcessorInput()
            let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
            this.icon = newJArray[ImageIconUnique](bufferedImageArray.length, default(ImageIconUnique))
            let defaultListModel: DefaultListModel = newDefaultListModel()
            block:
                var index: int32 = 0
                while index < bufferedImageArray.length:
                    defer: index = index +% 1
                    let width: float64 = bufferedImageArray[index].getWidth()
                    let height: float64 = bufferedImageArray[index].getHeight()
                    let newWidth: int32 = 52
                    let oldRatio: float64 = width / height
                    let newHeight: int32 = jToInt32(float64((float64(float64(newWidth)) / oldRatio)))
                    let iconBufferedImage: BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[index], newWidth, newHeight, true)
                    this.icon[index] = newImageIconUnique(iconBufferedImage, index)
                    defaultListModel.addElement(this.icon[index])
            this.imageJList.setModel(defaultListModel)
            this.updateOnPropertiesChange()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)

method updateImage*(this: ImageUnifierJPanel) =
        try:
            let bufferedImageArray: JArray[BufferedImage] = this.getImageProcessorInput().getBufferedImageArray()
            let tempBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](bufferedImageArray.length, default(BufferedImage))
            block:
                var index: int32 = 0
                while index < bufferedImageArray.length:
                    defer: index = index +% 1
                    let indexedImageIcon: ImageIconUnique = ImageIconUnique(JObject(this.imageJList.getModel().getElementAt(index)))
                    let bufferedImage: BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false)
                    tempBufferedImageArray[index] = bufferedImage
            var totalImages: int32 = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns()
            var averageRatio: float64 = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages)
            var averageRatioString: string = averageRatio.toString()
            if jLength(averageRatioString) > 4:
                averageRatioString = jSubstring(averageRatioString, 0, 4)
            this.avgRatioJTextField.setText(averageRatioString)
            this.fudgeItJButton.setEnabled(false)
            if (not this.imagesRatioUtil.isEqual(tempBufferedImageArray, totalImages)):
                if this.isImageFillIn:
                    this.fudgeItJButton.setEnabled(true)
            this.updateImage(tempBufferedImageArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImage", e)

method updateImageWithFudgedImages*(this: ImageUnifierJPanel) =
        try:
            let bufferedImageArray: JArray[BufferedImage] = this.getImageProcessorInput().getBufferedImageArray()
            let tempBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](bufferedImageArray.length, default(BufferedImage))
            block:
                var index: int32 = 0
                while index < bufferedImageArray.length:
                    defer: index = index +% 1
                    let indexedImageIcon: ImageIconUnique = ImageIconUnique(JObject(this.imageJList.getModel().getElementAt(index)))
                    let bufferedImage: BufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false)
                    tempBufferedImageArray[index] = bufferedImage
            let totalImages: int32 = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns()
            let averageRatio: float64 = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages)
            let fudgedBufferedImageArray: JArray[BufferedImage] = this.imagesRatioUtil.fudge(tempBufferedImageArray, totalImages, averageRatio)
            this.updateImage(fudgedBufferedImageArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImageWithFudgedImages", e)

method updateImage*(this: ImageUnifierJPanel, tempBufferedImageArray: JArray[BufferedImage]) =
        this.jresult = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, this.imageUnifierProperties)
        let image: Icon = newImageIcon(this.jresult)
        let label: JLabel = newJLabel(image)
        this.jScrollPane2.getViewport().add(label)
        this.updateUI()

method updateOnPropertiesChange*(this: ImageUnifierJPanel) =
        if this.rowsJTextField.getText().length() > 0 and this.columnsJTextField.getText().length() > 0 and this.cellWidthJTextField.getText().length() > 0 and this.cellHeightJTextField.getText().length() > 0:
            this.imageUnifierProperties = newImageUnifierProperties()
            this.imageUnifierProperties.setRows(this.rowsJTextField.getText())
            this.imageUnifierProperties.setColumns(this.columnsJTextField.getText())
            let imageUnifierCell: ImageUnifierCell = newImageUnifierCell(this.cellWidthJTextField.getText(), this.cellHeightJTextField.getText())
            this.imageUnifierProperties.setImageUnifierCell(imageUnifierCell)
            let cellRatio: float64 = (float64(imageUnifierCell.getWidth()) / imageUnifierCell.getHeight())
            var cellRatioString: string = cellRatio.toString()
            if jLength(cellRatioString) > 4:
                cellRatioString = jSubstring(cellRatioString, 0, 4)
            this.cellRatioJTextField.setText(cellRatioString)
            this.updateImage()

method initComponents*(this: ImageUnifierJPanel) =
        let commonPhoneStrings: CommonPhoneStrings = CommonPhoneStrings.getInstance()
        this.jScrollPane1 = newJScrollPane()
        this.imageJList = newJList()
        this.jScrollPane2 = newJScrollPane()
        this.jPanel1 = newJPanel()
        this.jButton1 = newJButton()
        this.upJButton = newJButton()
        this.downJButton = newJButton()
        this.fudgeItJButton = newJButton()
        this.jLabel2 = newJLabel()
        this.columnsJTextField = newJTextField()
        this.jLabel1 = newJLabel()
        this.rowsJTextField = newJTextField()
        this.jLabel3 = newJLabel()
        this.cellWidthJTextField = newJTextField()
        this.jLabel4 = newJLabel()
        this.cellHeightJTextField = newJTextField()
        this.jLabel5 = newJLabel()
        this.cellRatioJTextField = newJTextField()
        this.jLabel6 = newJLabel()
        this.avgRatioJTextField = newJTextField()
        this.jButton2 = newJButton()
        this.jButtonOrder = newJButton()
        this.setMinimumSize(newDimension(500, 375))
        this.setPreferredSize(newDimension(0, 0))
        this.imageJList.setMinimumSize(newDimension(50, 0))
        this.jScrollPane1.setViewportView(this.imageJList)
        this.jButton1.setText("Save")
        this.jButton1.addActionListener(newImageUnifierJPanel_Anon_initComponents_1(this))
        this.upJButton.setText("Up")
        this.upJButton.addActionListener(newImageUnifierJPanel_Anon_initComponents_2(this))
        this.downJButton.setText("Down")
        this.downJButton.addActionListener(newImageUnifierJPanel_Anon_initComponents_3(this))
        this.fudgeItJButton.setText("Fudge It!")
        this.fudgeItJButton.addActionListener(newImageUnifierJPanel_Anon_initComponents_4(this))
        this.jLabel2.setText("Columns:")
        this.columnsJTextField.setText(commonPhoneStrings.TWO)
        this.columnsJTextField.addActionListener(newImageUnifierJPanel_Anon_initComponents_5(this))
        this.columnsJTextField.addPropertyChangeListener(newImageUnifierJPanel_Anon_initComponents_6(this))
        this.columnsJTextField.addKeyListener(newImageUnifierJPanel_Anon_initComponents_7(this))
        this.jLabel1.setText("Rows:")
        this.rowsJTextField.setText(commonPhoneStrings.TWO)
        this.rowsJTextField.addActionListener(newImageUnifierJPanel_Anon_initComponents_8(this))
        this.jLabel3.setText("Cell Width:")
        this.cellWidthJTextField.setText("200")
        this.cellWidthJTextField.addActionListener(newImageUnifierJPanel_Anon_initComponents_9(this))
        this.jLabel4.setText("Cell Height:")
        this.cellHeightJTextField.setText("150")
        this.cellHeightJTextField.addActionListener(newImageUnifierJPanel_Anon_initComponents_10(this))
        this.jLabel5.setText("Cell Ratio:")
        this.cellRatioJTextField.setEditable(false)
        this.jLabel6.setText("Avg Image Ratio:")
        this.avgRatioJTextField.setEditable(false)
        this.jButton2.setText(this.commonStrings.UPDATE)
        this.jButton2.addActionListener(newImageUnifierJPanel_Anon_initComponents_11(this))
        this.jButtonOrder.setText("Order")
        this.jButtonOrder.addActionListener(newImageUnifierJPanel_Anon_initComponents_12(this))
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel1Layout.createSequentialGroup().addContainerGap().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jButton1, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.upJButton, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 10, Short.MAX_VALUE).addComponent(this.downJButton, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE)).addComponent(this.fudgeItJButton, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE)).addComponent(this.avgRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.jLabel6, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.jLabel5, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.cellHeightJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.cellWidthJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent(this.jButton2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel2).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.rowsJTextField, GroupLayout.DEFAULT_SIZE, 103, Short.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.columnsJTextField, GroupLayout.DEFAULT_SIZE, 102, Short.MAX_VALUE).addGap(1, 1, 1)))).addComponent(this.jButtonOrder, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE)).addContainerGap()))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addContainerGap().addComponent(this.jButton1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.upJButton).addComponent(this.downJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jButtonOrder).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.fudgeItJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.columnsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.rowsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.cellWidthJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.cellHeightJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jButton2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(7, 7, 7).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.avgRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(66, 66, 66)))
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jScrollPane2, GroupLayout.DEFAULT_SIZE, 527, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jPanel1, GroupLayout.Alignment.LEADING, 0, 445, Short.MAX_VALUE).addComponent(this.jScrollPane2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE).addComponent(this.jScrollPane1, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE)).addContainerGap()))

method jButton2ActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateOnPropertiesChange()

method columnsJTextFieldKeyPressed*(this: ImageUnifierJPanel, evt: KeyEvent) =
        discard

method columnsJTextFieldKeyTyped*(this: ImageUnifierJPanel, evt: KeyEvent) =
        discard

method columnsJTextFieldPropertyChange*(this: ImageUnifierJPanel, evt: PropertyChangeEvent) =
        discard

method fudgeItJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateImageWithFudgedImages()

method cellHeightJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateOnPropertiesChange()

method cellWidthJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateOnPropertiesChange()

method columnsJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateOnPropertiesChange()

method rowsJTextFieldActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        this.updateOnPropertiesChange()

method jButton1ActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        try:
            let fileArray: JArray[JFile] = this.imageProcessorInput.getFiles()
            let file: JFile = fileArray[0]
            var filePath: string = file.getAbsolutePath()
            let extensionIndex: int32 = jIndexOf(filePath, this.imageStrings.PNG_EXTENSION)
            filePath = newStringMaker().append(jSubstring(filePath, 0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).appendint(int32(this.imageUnifierProperties.getColumns())).append("_By_").appendint(int32(this.imageUnifierProperties.getRows())).append("_Unified").append(this.imageStrings.PNG_EXTENSION).toString()
            this.logUtil.putF(jstr("New File Path: ") & jstr(filePath), this, StringUtil.getInstance().EMPTY_STRING)
            let outputFile: JFile = newJFile(filePath)
            ImagePersistanceUtil.getInstance().saveWithBatik(FileWrapperUtil.wrapFile(outputFile), this.jresult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "jButton1ActionPerformed", e)

method downJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        var index: int32 = this.imageJList.getSelectedIndex()
        var defaultListModel: DefaultListModel = DefaultListModel(JObject(this.imageJList.getModel()))
        if index >= 0 and index +% 1 < defaultListModel.size():
            var indexedImageIcon: ImageIconUnique = ImageIconUnique(JObject(defaultListModel.remove(index)))
            defaultListModel.insertElementAt(indexedImageIcon, index +% 1)
            this.imageJList.setSelectedIndex(index +% 1)
            this.updateImage()

method upJButtonActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        var index: int32 = this.imageJList.getSelectedIndex()
        if index > 0:
            var defaultListModel: DefaultListModel = DefaultListModel(JObject(this.imageJList.getModel()))
            var indexedImageIcon: ImageIconUnique = ImageIconUnique(JObject(defaultListModel.remove(index)))
            defaultListModel.insertElementAt(indexedImageIcon, index -% 1)
            this.imageJList.setSelectedIndex(index -% 1)
            this.updateImage()

method jButtonOrderActionPerformed*(this: ImageUnifierJPanel, evt: ActionEvent) =
        var defaultListModel: DefaultListModel = DefaultListModel(JObject(this.imageJList.getModel()))
        var size: int32 = defaultListModel.size()
        var last: int32 = size -% 1
        block:
            var index: int32 = last
            while index >= 0:
                defer: index = index -% 1
                var indexedImageIcon: ImageIconUnique = ImageIconUnique(JObject(defaultListModel.remove(last)))
                defaultListModel.insertElementAt(indexedImageIcon, last -% index)
        if size > 0:
            this.imageJList.setSelectedIndex(0)
            this.updateImage()

method getImageProcessorInput*(this: ImageUnifierJPanel): ImageProcessorInput {.discardable.} =
        return this.imageProcessorInput

method setImageProcessorInput*(this: ImageUnifierJPanel, imageProcessorInput: ImageProcessorInput) =
        this.imageProcessorInput = imageProcessorInput
        this.init()

when declared(newImageUnifierJPanelHook1):
    newImageUnifierJPanelHook1 = proc (imageProcessorInput: ImageProcessorInput): JPanel = newImageUnifierJPanel(imageProcessorInput)

