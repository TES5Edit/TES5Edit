object xeNavFrame: TxeNavFrame
  Left = 0
  Top = 0
  Width = 455
  Height = 603
  TabOrder = 0
  OnResize = FrameResize
  object lblFilterHint: TLabel
    AlignWithMargins = True
    Left = 3
    Top = 28
    Width = 449
    Height = 26
    Margins.Bottom = 9
    Align = alTop
    Caption = 
      'A filter has been applied. The treeview contents is fossilized a' +
      'nd will not adjust structure to changes.  Please remove or re-ap' +
      'ply the filter if necessary.'
    Visible = False
    WordWrap = True
  end
  object vstNav: TVirtualEditTree
    Left = 0
    Top = 63
    Width = 455
    Height = 511
    Align = alClient
    BevelInner = bvNone
    Colors.SelectionRectangleBlendColor = clGray
    Colors.SelectionRectangleBorderColor = clBlack
    DragOperations = [doCopy]
    Header.AutoSizeIndex = 2
    Header.Height = 21
    Header.Options = [hoAutoResize, hoColumnResize, hoDrag, hoShowSortGlyphs, hoVisible]
    Header.SortColumn = 0
    HintMode = hmTooltip
    IncrementalSearch = isVisibleOnly
    NodeDataSize = 8
    ParentShowHint = False
    SelectionBlendFactor = 80
    SelectionCurveRadius = 3
    ShowHint = True
    TabOrder = 0
    TreeOptions.AutoOptions = [toAutoDropExpand, toAutoScroll, toAutoScrollOnExpand, toAutoSort, toAutoSpanColumns, toAutoTristateTracking, toAutoDeleteMovedNodes, toAutoChangeScale, toAutoFreeOnCollapse]
    TreeOptions.MiscOptions = [toAcceptOLEDrop, toInitOnSave, toToggleOnDblClick, toWheelPanning]
    TreeOptions.PaintOptions = [toPopupMode, toShowButtons, toShowDropmark, toShowHorzGridLines, toShowRoot, toShowTreeLines, toShowVertGridLines, toThemeAware, toUseBlendedImages, toFullVertGridLines, toUseBlendedSelection]
    TreeOptions.SelectionOptions = [toFullRowSelect, toLevelSelectConstraint, toMultiSelect, toRightClickSelect]
    TreeOptions.StringOptions = [toShowStaticText, toAutoAcceptEditChange]
    OnBeforeItemErase = vstNavBeforeItemErase
    OnChange = vstNavChange
    OnCompareNodes = vstNavCompareNodes
    OnDragAllowed = vstNavDragAllowed
    OnDragOver = vstNavDragOver
    OnExpanding = vstNavExpanding
    OnFocusChanged = vstNavFocusChanged
    OnFreeNode = vstNavFreeNode
    OnGetText = vstNavGetText
    OnPaintText = vstNavPaintText
    OnHeaderClick = vstNavHeaderClick
    OnIncrementalSearch = vstNavIncrementalSearch
    OnInitChildren = vstNavInitChildren
    OnInitNode = vstNavInitNode
    OnKeyDown = vstNavKeyDown
    OnKeyPress = vstNavKeyPress
    Columns = <
      item
        Position = 0
        Text = 'FormID'
        Width = 201
      end
      item
        Position = 1
        Text = 'EditorID'
        Width = 125
      end
      item
        Position = 2
        Text = 'Name'
        Width = 125
      end>
  end
  object pnlSearch: TPanel
    Left = 0
    Top = 0
    Width = 455
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object pnlNavTopFormID: TPanel
      Left = 0
      Top = 0
      Width = 123
      Height = 25
      Align = alLeft
      AutoSize = True
      BevelOuter = bvNone
      Padding.Left = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 0
      object edFormIDSearch: TLabeledEdit
        Left = 41
        Top = 0
        Width = 79
        Height = 21
        EditLabel.Width = 35
        EditLabel.Height = 21
        EditLabel.Caption = '&FormID'
        LabelPosition = lpLeft
        TabOrder = 0
        Text = ''
        StyleElements = [seFont, seBorder]
        OnChange = edFormIDSearchChange
        OnEnter = edFormIDSearchEnter
        OnKeyDown = edFormIDSearchKeyDown
      end
    end
    object pnlNavTopEditorID: TPanel
      Left = 123
      Top = 0
      Width = 332
      Height = 25
      Align = alClient
      BevelOuter = bvNone
      Padding.Left = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 1
      DesignSize = (
        332
        25)
      object edEditorIDSearch: TLabeledEdit
        Left = 64
        Top = 0
        Width = 267
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        EditLabel.Width = 42
        EditLabel.Height = 21
        EditLabel.Caption = '&Editor ID'
        LabelPosition = lpLeft
        TabOrder = 0
        Text = ''
        StyleElements = [seFont, seBorder]
        OnChange = edEditorIDSearchChange
        OnEnter = edEditorIDSearchEnter
        OnKeyDown = edEditorIDSearchKeyDown
      end
    end
  end
  object pnlNavBottom: TPanel
    Left = 0
    Top = 574
    Width = 455
    Height = 29
    Align = alBottom
    Alignment = taLeftJustify
    BevelOuter = bvNone
    BevelWidth = 3
    TabOrder = 2
    DesignSize = (
      455
      29)
    object edFileNameFilter: TLabeledEdit
      Left = 98
      Top = 6
      Width = 306
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      EditLabel.AlignWithMargins = True
      EditLabel.Width = 86
      EditLabel.Height = 21
      EditLabel.Caption = 'F&ilter by filename:'
      LabelPosition = lpLeft
      TabOrder = 0
      Text = ''
      StyleElements = [seFont, seBorder]
      OnChange = edFileNameFilterChange
      OnKeyDown = edFileNameFilterKeyDown
      OnKeyPress = edFileNameFilterKeyPress
    end
    object cbRegExFilter: TCheckBox
      Left = 408
      Top = 7
      Width = 50
      Height = 17
      Anchors = [akTop, akRight]
      Caption = '&RegEx'
      TabOrder = 1
      OnClick = cbRegExFilterClick
    end
  end
end
