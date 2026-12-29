object xeViewFrame: TxeViewFrame
  Left = 0
  Top = 0
  Width = 894
  Height = 570
  TabOrder = 0
  object vstView: TVirtualEditTree
    AlignWithMargins = True
    Left = 0
    Top = 25
    Width = 894
    Height = 545
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Align = alClient
    BevelInner = bvNone
    BevelKind = bkSoft
    BorderStyle = bsNone
    ClipboardFormats.Strings = (
      'Plain text'
      'Virtual Tree Data')
    DragOperations = [doCopy]
    Header.AutoSizeIndex = 1
    Header.Height = 21
    Header.Options = [hoColumnResize, hoDblClickResize, hoDrag, hoOwnerDraw, hoVisible]
    HintMode = hmTooltip
    HotCursor = crHandPoint
    LineStyle = lsCustomStyle
    NodeDataSize = 8
    ParentShowHint = False
    SelectionBlendFactor = 48
    SelectionCurveRadius = 3
    ShowHint = True
    TabOrder = 0
    TreeOptions.AutoOptions = [toAutoDropExpand, toAutoScroll, toAutoScrollOnExpand, toAutoTristateTracking, toAutoDeleteMovedNodes, toAutoChangeScale]
    TreeOptions.MiscOptions = [toAcceptOLEDrop, toEditable, toGridExtensions, toInitOnSave, toWheelPanning, toFullRowDrag, toEditOnClick]
    TreeOptions.PaintOptions = [toHotTrack, toShowButtons, toShowHorzGridLines, toShowRoot, toShowTreeLines, toShowVertGridLines, toThemeAware, toUseBlendedImages, toFullVertGridLines, toUseBlendedSelection]
    TreeOptions.SelectionOptions = [toExtendedFocus, toFullRowSelect, toRightClickSelect, toSimpleDrawSelection]
    TreeOptions.StringOptions = [toAutoAcceptEditChange]
    OnAdvancedHeaderDraw = vstViewAdvancedHeaderDraw
    OnBeforeCellPaint = vstViewBeforeCellPaint
    OnBeforeItemErase = vstViewBeforeItemErase
    OnClick = vstViewClick
    OnCollapsed = vstViewCollapsed
    OnCreateEditor = vstViewCreateEditor
    OnDblClick = vstViewDblClick
    OnDragAllowed = vstViewDragAllowed
    OnDragOver = vstViewDragOver
    OnDragDrop = vstViewDragDrop
    OnEditing = vstViewEditing
    OnExpanded = vstViewExpanded
    OnExpanding = vstViewExpanding
    OnFocusChanged = vstViewFocusChanged
    OnFocusChanging = vstViewFocusChanging
    OnGetText = vstViewGetText
    OnPaintText = vstViewPaintText
    OnHeaderClick = vstViewHeaderClick
    OnHeaderDrawQueryElements = vstViewHeaderDrawQueryElements
    OnHeaderMouseDown = vstViewHeaderMouseDown
    OnHeaderMouseMove = vstViewHeaderMouseMove
    OnInitChildren = vstViewInitChildren
    OnInitNode = vstViewInitNode
    OnKeyDown = vstViewKeyDown
    OnKeyPress = vstViewKeyPress
    OnNewText = vstViewNewText
    OnResize = vstViewResize
    OnScroll = vstViewScroll
    Columns = <
      item
        Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coFixed]
        Position = 0
        Text = 'Labels'
        Width = 250
      end
      item
        Position = 1
        Text = 'Values'
        Width = 233
      end>
  end
  object pnlViewTop: TPanel
    Left = 0
    Top = 0
    Width = 894
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object fpnlViewFilter: TFlowPanel
      Left = 0
      Top = 0
      Width = 828
      Height = 25
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      OnResize = fpnlViewFilterResize
      object bnPinned: TSpeedButton
        Left = 0
        Top = 0
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Caption = #55357#56524
        Flat = True
        OnClick = bnPinnedClick
      end
      object lblViewFilterName: TLabel
        AlignWithMargins = True
        Left = 26
        Top = 7
        Width = 73
        Height = 13
        Margins.Top = 7
        Caption = 'Filter by &Name:'
        FocusControl = edViewFilterName
      end
      object edViewFilterName: TEdit
        AlignWithMargins = True
        Left = 105
        Top = 3
        Width = 121
        Height = 21
        TabOrder = 0
        OnChange = edViewFilterChange
        OnKeyDown = edViewFilterNameKeyDown
        OnKeyPress = edViewFilterKeyPress
      end
      object cobViewFilter: TComboBox
        AlignWithMargins = True
        Left = 232
        Top = 3
        Width = 53
        Height = 21
        AutoDropDown = True
        AutoCloseUp = True
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 1
        Text = 'and'
        OnChange = edViewFilterChange
        OnKeyDown = edViewFilterNameKeyDown
        Items.Strings = (
          'and'
          'or')
      end
      object lblViewFilterValue: TLabel
        AlignWithMargins = True
        Left = 291
        Top = 7
        Width = 45
        Height = 13
        Margins.Top = 7
        Caption = 'by &Value:'
        FocusControl = edViewFilterValue
      end
      object edViewFilterValue: TEdit
        AlignWithMargins = True
        Left = 342
        Top = 3
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = edViewFilterChange
        OnKeyDown = edViewFilterNameKeyDown
        OnKeyPress = edViewFilterKeyPress
      end
      object fpnlViewFilterKeep: TFlowPanel
        AlignWithMargins = True
        Left = 469
        Top = 0
        Width = 325
        Height = 27
        Margins.Top = 0
        Margins.Bottom = 0
        BevelOuter = bvNone
        TabOrder = 3
        object lblViewFilterKeep: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 7
          Width = 24
          Height = 13
          Margins.Top = 7
          Caption = 'Keep'
        end
        object cbViewFilterKeepChildren: TCheckBox
          AlignWithMargins = True
          Left = 33
          Top = 3
          Width = 54
          Height = 21
          Caption = '&children'
          TabOrder = 0
          OnClick = edViewFilterChange
        end
        object cbViewFilterKeepSiblings: TCheckBox
          AlignWithMargins = True
          Left = 93
          Top = 3
          Width = 54
          Height = 21
          Caption = '&siblings'
          TabOrder = 1
          OnClick = edViewFilterChange
        end
        object cbViewFilterKeepParentsSiblings: TCheckBox
          AlignWithMargins = True
          Left = 153
          Top = 3
          Width = 96
          Height = 21
          Caption = '&parent'#39's siblings'
          TabOrder = 2
          OnClick = edViewFilterChange
        end
        object cbViewFilterKeepAll: TCheckBox
          AlignWithMargins = True
          Left = 255
          Top = 3
          Width = 60
          Height = 21
          Hint = 'Search and hide nothing: Enter and F3 go to the next row, Shift+F3 to the previous one'
          Caption = '&all rows'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          OnClick = edViewFilterChange
        end
      end
    end
    object pnlViewTopLegend: TPanel
      Left = 828
      Top = 0
      Width = 66
      Height = 25
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 1
      object bnLegend: TSpeedButton
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 60
        Height = 21
        Align = alTop
        AllowAllUp = True
        GroupIndex = 1
        Caption = 'Legend'
        Flat = True
        OnClick = bnLegendClick
      end
    end
  end
  object tmrUpdateColumnWidths: TTimer
    Enabled = False
    Interval = 50
    OnTimer = tmrUpdateColumnWidthsTimer
    Left = 192
    Top = 408
  end
  object tmrPendingSetActive: TTimer
    Enabled = False
    Interval = 50
    OnTimer = tmrPendingSetActiveTimer
    Left = 192
    Top = 456
  end
  object tmrViewFilterApply: TTimer
    Enabled = False
    Interval = 250
    OnTimer = tmrViewFilterApplyTimer
    Left = 56
    Top = 352
  end
end
