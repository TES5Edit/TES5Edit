object xeFilesFrame: TxeFilesFrame
  Left = 0
  Top = 0
  Width = 455
  Height = 603
  TabOrder = 0
  object pnlFilePath: TPanel
    Left = 0
    Top = 0
    Width = 455
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      455
      25)
    object edFilePath: TLabeledEdit
      Left = 64
      Top = 0
      Width = 388
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      EditLabel.Width = 42
      EditLabel.Height = 21
      EditLabel.Caption = 'File &path'
      LabelPosition = lpLeft
      TabOrder = 0
      Text = ''
      StyleElements = [seFont, seBorder]
      OnChange = edFilePathChange
      OnEnter = edFilePathEnter
      OnKeyDown = edFilePathKeyDown
    end
  end
  object vstFiles: TVirtualEditTree
    Left = 0
    Top = 25
    Width = 455
    Height = 578
    Align = alClient
    BevelInner = bvNone
    Colors.SelectionRectangleBlendColor = clGray
    Colors.SelectionRectangleBorderColor = clBlack
    Header.AutoSizeIndex = 0
    Header.Height = 21
    Header.Options = [hoAutoResize, hoVisible]
    HintMode = hmTooltip
    IncrementalSearch = isVisibleOnly
    NodeDataSize = 8
    ParentShowHint = False
    SelectionBlendFactor = 80
    SelectionCurveRadius = 3
    ShowHint = True
    TabOrder = 0
    TreeOptions.AutoOptions = [toAutoScroll, toAutoScrollOnExpand, toAutoTristateTracking, toAutoChangeScale]
    TreeOptions.MiscOptions = [toInitOnSave, toToggleOnDblClick, toWheelPanning]
    TreeOptions.PaintOptions = [toPopupMode, toShowButtons, toShowDropmark, toShowHorzGridLines, toShowRoot, toShowTreeLines, toThemeAware, toUseBlendedImages, toUseBlendedSelection]
    TreeOptions.SelectionOptions = [toFullRowSelect, toRightClickSelect]
    TreeOptions.StringOptions = []
    OnChange = vstFilesChange
    OnFreeNode = vstFilesFreeNode
    OnGetText = vstFilesGetText
    OnPaintText = vstFilesPaintText
    OnIncrementalSearch = vstFilesIncrementalSearch
    OnInitChildren = vstFilesInitChildren
    OnInitNode = vstFilesInitNode
    Columns = <
      item
        Position = 0
        Text = 'Name'
        Width = 451
      end>
  end
end
