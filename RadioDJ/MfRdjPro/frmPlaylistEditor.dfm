object frmPlaylistEditor: TfrmPlaylistEditor
  Left = 0
  Top = 0
  Margins.Left = 0
  Margins.Top = 0
  Margins.Right = 0
  Margins.Bottom = 0
  BorderIcons = []
  BorderStyle = bsSizeToolWin
  Caption = 'Playlist Composer'
  ClientHeight = 775
  ClientWidth = 1264
  Color = clWindow
  Constraints.MinHeight = 814
  Constraints.MinWidth = 1280
  DefaultMonitor = dmDesktop
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  ShowHint = True
  StyleElements = [seFont, seClient]
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object pnlClient: TPanel
    Left = 0
    Top = 163
    Width = 1264
    Height = 583
    Hint = 'Browse the library and arrange tracks in the selected playlist.'
    Align = alClient
    BevelOuter = bvNone
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    ExplicitHeight = 575
    object splLeft: TSplitter
      Left = 520
      Top = 0
      Width = 5
      Height = 583
      Hint = 'Drag to resize the library and playlist areas.'
      Color = clGray
      MinSize = 5
      ParentColor = False
      ExplicitHeight = 643
    end
    object pnlLibrary: TPanel
      Left = 0
      Top = 0
      Width = 520
      Height = 583
      Hint = 
        'Library search results. Select a track and click Add to append i' +
        't to the current playlist.'
      Align = alLeft
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitHeight = 575
      object grdLibrary: TStringGrid
        Left = 1
        Top = 1
        Width = 518
        Height = 581
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        Color = 5850948
        DefaultRowHeight = 20
        DoubleBuffered = False
        DrawingStyle = gdsGradient
        FixedColor = 5850948
        FixedCols = 0
        RowCount = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        GradientEndColor = clGray
        GradientStartColor = 5850948
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goEditing, goRowSelect]
        ParentDoubleBuffered = False
        ParentFont = False
        TabOrder = 0
        OnDblClick = grdLibraryDblClick
        OnMouseDown = grdLibraryMouseDown
        OnSelectCell = grdLibrarySelectCell
        OnSetEditText = grdLibrarySetEditText
        ExplicitHeight = 573
      end
    end
    object pnlActions: TPanel
      Left = 525
      Top = 0
      Width = 119
      Height = 583
      Hint = 
        'Add, remove and arrange playlist tracks, manage the library or o' +
        'pen the planner.'
      Align = alLeft
      Color = 5850948
      ParentBackground = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      ExplicitLeft = 522
      ExplicitHeight = 575
      object shpPlanner: TShape
        Left = 5
        Top = 520
        Width = 110
        Height = 51
        Brush.Color = 11044352
        Pen.Color = 11656197
        Shape = stRoundRect
      end
      object btnAddToPlaylist: TMPxpButton
        Left = 10
        Top = 101
        Width = 100
        Height = 40
        Hint = 
          'Append the selected library track to the current playlist and sa' +
          've the playlist.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Add'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC000000C40E0000C40E00001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0000000F000000
          00000000000000000FF0000000000000000000000FFF00000000000000000000
          0FFFF00000000000000000000FFFFF00000000000000000000FFFFF000000000
          00000000000FFFFF00000000000000000000FFFFF00000000000000000000FFF
          FF000000000000000000FFFFF000000000000000000FFFFF0000000000000000
          00FFFFF000000000000000000FFFFF0000000000000000000FFFF00000000000
          000000000FFF000000000000000000000FF0000000000000000000000F000000
          000000000000}
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        NumGlyphs = 1
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnAddToPlaylistClick
      end
      object btnRemoveFromPlaylist: TMPxpButton
        Left = 10
        Top = 147
        Width = 100
        Height = 40
        Hint = 
          'Remove the selected entry from the current playlist and save. Th' +
          'e library track and media file are preserved.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Remove'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC000000C40E0000C40E00001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0000000000000F
          0000000000000000000000FF000000000000000000000FFF0000000000000000
          0000FFFF0000000000000000000FFFFF000000000000000000FFFFF000000000
          000000000FFFFF000000000000000000FFFFF000000000000000000FFFFF0000
          0000000000000000FFFFF00000000000000000000FFFFF000000000000000000
          00FFFFF00000000000000000000FFFFF00000000000000000000FFFF00000000
          0000000000000FFF0000000000000000000000FF00000000000000000000000F
          000000000000}
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        LightColor = 12348265
        NumGlyphs = 1
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnRemoveFromPlaylistClick
      end
      object btnMoveUp: TMPxpButton
        Left = 10
        Top = 200
        Width = 100
        Height = 40
        Hint = 
          'Move the selected playlist entry one position up and save the ne' +
          'w order.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Move Up'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC000000C40E0000C40E00001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000FFFFF0000000FFFFF000
          00000FFFFF00000FFFFF0000000000FFFFF000FFFFF000000000000FFFFF0FFF
          FF00000000000000FFFFFFFFF0000000000000000FFFFFFF0000000000000000
          00FFFFF00000000000000000000FFF0000000000000000000000F00000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000}
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        NumGlyphs = 1
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnMoveUpClick
      end
      object btnMoveDown: TMPxpButton
        Left = 10
        Top = 246
        Width = 100
        Height = 40
        Hint = 
          'Move the selected playlist entry one position down and save the ' +
          'new order.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Move Down'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Glyph.Data = {
          42010000424D4201000000000000760000002800000011000000110000000100
          040000000000CC000000C40E0000C40E00001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000F0000000000000000000000FFF00000000000000000000FFFFF000000000
          000000000FFFFFFF0000000000000000FFFFFFFFF00000000000000FFFFF0FFF
          FF000000000000FFFFF000FFFFF0000000000FFFFF00000FFFFF00000000FFFF
          F0000000FFFFF000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000}
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphBottom
        LightColor = 12348265
        NumGlyphs = 1
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnMoveDownClick
      end
      object MPxpButton1: TMPxpButton
        Left = 10
        Top = 10
        Width = 100
        Height = 40
        Hint = 'Open the Tag Editor for the selected library track.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Tag Editor'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnTagEditorClick
      end
      object btnScanFolder: TMPxpButton
        Left = 10
        Top = 320
        Width = 100
        Height = 40
        Hint = 
          'Scan a folder and its subfolders in the background, adding new t' +
          'racks while preserving the existing library.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Scan Folder...'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnScanFolderClick
      end
      object btnCancelScan: TMPxpButton
        Left = 10
        Top = 366
        Width = 100
        Height = 40
        Hint = 'Request cancellation of the current background library scan.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Cancel Scan'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnCancelScanClick
      end
      object btnClearLibrary: TMPxpButton
        Left = 10
        Top = 412
        Width = 100
        Height = 40
        Hint = 
          'After confirmation, clear the entire library database, including' +
          ' tracks and playlist entries that reference them. Media files ar' +
          'e preserved.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Clear Library'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnClearLibraryClick
      end
      object btnClearMissingTracks: TMPxpButton
        Left = 10
        Top = 458
        Width = 100
        Height = 40
        Hint = 
          'Remove entries marked missing, no audio or unsupported from the ' +
          'selected playlist only. Wait for audio checks to finish. Library' +
          ' tracks and files are preserved.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Clean Playlist'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        WordWrap = True
        OnClick = btnClearMissingTracksClick
      end
      object btnPlaylistPlanner: TMPxpButton
        Left = 10
        Top = 526
        Width = 100
        Height = 40
        Hint = 
          'Show or hide the Playlist Planner. Hiding it does not stop a run' +
          'ning plan or cancel an armed schedule.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Planner'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Behavior = bbCheckBox
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = 9889633
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = [fsBold]
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        UseHotTrackFont = True
        WordWrap = True
        OnClick = btnPlaylistPlannerClick
      end
    end
    object grdPlaylist: TStringGrid
      Left = 644
      Top = 0
      Width = 620
      Height = 583
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      Color = 5850948
      DefaultRowHeight = 20
      DrawingStyle = gdsGradient
      FixedColor = 5850948
      FixedCols = 0
      RowCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      GradientEndColor = clGray
      GradientStartColor = 5850948
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goEditing, goRowSelect]
      ParentFont = False
      TabOrder = 2
      OnMouseDown = grdPlaylistMouseDown
      OnMouseMove = grdPlaylistMouseMove
      ExplicitLeft = 643
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 37
    Width = 1264
    Height = 126
    Hint = 'Search the library, select a file and manage saved playlists.'
    Align = alTop
    BevelOuter = bvNone
    Color = 5850948
    ParentBackground = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object lblSearch: TLabel
      Left = 15
      Top = 21
      Width = 81
      Height = 21
      Hint = 
        'Enter text to search the library for an artist, title or other t' +
        'rack information.'
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Search for:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object Label1: TLabel
      Left = 15
      Top = 71
      Width = 81
      Height = 21
      Hint = 
        'File selected using Open File. Right-click the file field for av' +
        'ailable actions.'
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'File:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object edtSearch: TEdit
      Left = 102
      Top = 18
      Width = 320
      Height = 27
      Hint = 'Enter search text, then click Search to filter the library.'
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvNone
      BevelKind = bkFlat
      BevelOuter = bvRaised
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object btnSearch: TMPxpButton
      Left = 428
      Top = 8
      Width = 100
      Height = 40
      Hint = 'Search the library using the text in the search field.'
      Alignment = taCenter
      AllowAllUp = True
      Caption = 'Search'
      Color = 6303744
      ColorWhenDown = 11363625
      ColorWhenUp = 6303744
      ColorStyle = lcsQuicken
      Behavior = bbPushButton
      ImageIndexUnchecked = 1
      ImageIndexChecked = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = 5850948
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      Transparent = True
      OnClick = btnSearchClick
    end
    object btnClearSearch: TMPxpButton
      Left = 535
      Top = 8
      Width = 100
      Height = 40
      Hint = 
        'Clear the search and selected file fields, and show the full lib' +
        'rary again.'
      Alignment = taCenter
      AllowAllUp = True
      Caption = 'Clear'
      Color = 6303744
      ColorWhenDown = 11363625
      ColorWhenUp = 6303744
      ColorStyle = lcsQuicken
      Behavior = bbPushButton
      ImageIndexUnchecked = 1
      ImageIndexChecked = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = 5850948
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      Transparent = True
      OnClick = btnClearSearchClick
    end
    object pnlPlaylist: TPanel
      Left = 644
      Top = -1
      Width = 619
      Height = 127
      Hint = 'Select, create, delete, import or export a saved playlist.'
      BevelOuter = bvSpace
      Color = 5850948
      ParentBackground = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      object lblPlaylist: TLabel
        Left = 4
        Top = 19
        Width = 62
        Height = 23
        Hint = 
          'Choose a saved playlist. Double-click the playlist selector for ' +
          'channel actions.'
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Playlist:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Layout = tlCenter
      end
      object lblPlayListDuration: TLabel
        Left = 15
        Top = 104
        Width = 107
        Height = 16
        Hint = 'Total duration of the currently loaded playlist.'
        Caption = 'Playlist Duration: 0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Layout = tlCenter
      end
      object cbPlaylists: TComboBox
        Left = 72
        Top = 19
        Width = 329
        Height = 22
        Hint = 
          'Select a saved playlist to load it and check its audio in the ba' +
          'ckground. Double-click for channel actions.'
        BevelInner = bvLowered
        BevelKind = bkFlat
        BevelOuter = bvNone
        Style = csOwnerDrawFixed
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnChange = cbPlaylistsChange
        OnDblClick = cbPlaylistsDblClick
      end
      object btnDeletePlaylist: TMPxpButton
        Left = 512
        Top = 9
        Width = 100
        Height = 40
        Hint = 
          'Delete the selected playlist after confirmation. Library tracks ' +
          'and media files are preserved.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Delete'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnDeletePlaylistClick
      end
      object btnNewPlaylist: TMPxpButton
        Left = 407
        Top = 9
        Width = 100
        Height = 40
        Hint = 'Enter a name to create and select a new empty playlist.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'New'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        ImageIndexUnchecked = 1
        ImageIndexChecked = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        OnClick = btnNewPlaylistClick
      end
      object btnImportM3u8: TMPxpButton
        Left = 406
        Top = 54
        Width = 100
        Height = 40
        Hint = 
          'Import an M3U8 file into the playlist library. Review the import' +
          'ed entries and their Audio Status before playback.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Import from M3U8...'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        WordWrap = True
        OnClick = btnImportM3u8Click
      end
      object btnExportM3u8: TMPxpButton
        Left = 512
        Top = 54
        Width = 100
        Height = 40
        Hint = 
          'Export the selected playlist to an M3U8 file. Media files are no' +
          't copied.'
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Export to M3U8...'
        Color = 5914932
        ColorWhenDown = 11363625
        ColorWhenUp = 5914932
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -18
        HotTrackFont.Name = 'Segoe UI'
        HotTrackFont.Style = []
        Layout = blGlyphRight
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        Transparent = True
        WordWrap = True
        OnClick = btnExportM3u8Click
      end
    end
    object btnOpenFile: TMPxpButton
      Left = 535
      Top = 59
      Width = 100
      Height = 40
      Hint = 
        'Choose a file, then right-click its name in the file field to ad' +
        'd it to a playlist or use channel actions.'
      Alignment = taCenter
      AllowAllUp = True
      Caption = 'Open File'
      Color = 6303744
      ColorWhenDown = 11363625
      ColorWhenUp = 6303744
      ColorStyle = lcsQuicken
      Behavior = bbPushButton
      ImageIndexUnchecked = 1
      ImageIndexChecked = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = 5850948
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      Transparent = True
      OnClick = btnOpenFileClick
    end
    object edFileName: TEdit
      Left = 101
      Top = 68
      Width = 427
      Height = 26
      Hint = 
        'Selected file: use Open File to choose a file, then right-click ' +
        'here for available actions.'
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvNone
      BevelKind = bkFlat
      BevelOuter = bvRaised
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 5
      OnMouseDown = edFileNameMouseDown
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 746
    Width = 1264
    Height = 29
    Hint = 'Current editor activity and operation results.'
    Align = alBottom
    BevelOuter = bvLowered
    Color = 5850948
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clAqua
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitTop = 738
    object lblStatus: TLabel
      Left = 8
      Top = 7
      Width = 35
      Height = 16
      Hint = 
        'Current operation, scan progress, audio-check progress or result' +
        ' message.'
      Caption = 'Ready'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
  end
  object pnlCaption: TPanel
    Left = 0
    Top = 0
    Width = 1264
    Height = 37
    Hint = 'Playlist Composer window title and window controls.'
    Align = alTop
    Color = 4865081
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnMouseDown = pnlCaptionMouseDown
    object lblCaption: TLabel
      Left = 1
      Top = 1
      Width = 152
      Height = 35
      Hint = 
        'Playlist Composer: manage your library and build saved playlists' +
        '.'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 'Playlist Composer'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9891585
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
      OnMouseDown = pnlCaptionMouseDown
    end
    object btnMaxNormal: TMPxpButton
      Left = 1130
      Top = 1
      Width = 67
      Height = 35
      Hint = 'Switch the Playlist Composer between maximized and normal size.'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Align = alRight
      Alignment = taCenter
      AllowAllUp = True
      Caption = ''
      Color = 5914932
      ColorWhenDown = 11363625
      ColorWhenUp = 5914932
      Behavior = bbPushButton
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC000000C40E0000C40E00001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF000FFFFFFFFFFF
        FFFF00000000FFFFFFFFFFFFFFFFF0000000FF8888888888888FF0000000FF80
        00000000008FF0000000FF8000000000008FF0000000FF8000000000008FF000
        0000FF8000000000008FF0000000FF8000000000008FF0000000FF8000000000
        008FF0000000FF8000000000008FF0000000FF8000000000008FF0000000FF80
        00000000008FF0000000FF8000000000008FF0000000FF8000000000008FF000
        0000FF8888888888888FF0000000FFFFFFFFFFFFFFFFF00000000FFFFFFFFFFF
        FFFF00000000}
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = clWhite
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      NumGlyphs = 1
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      Transparent = True
      OnClick = btnMaxNormalClick
      ExplicitLeft = 1063
    end
    object btnExit: TMPxpButton
      Left = 1197
      Top = 1
      Width = 66
      Height = 35
      Hint = 
        'Close the Playlist Composer. A running or armed plan continues; ' +
        'use Stop plan in the planner to cancel it.'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Align = alRight
      Alignment = taCenter
      AllowAllUp = True
      Caption = ''
      Color = 5914932
      ColorWhenDown = 11363625
      ColorWhenUp = 5914932
      Behavior = bbPushButton
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC000000C40E0000C40E00001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00099900000000
        0999000000009999900000009999900000009999990000099999900000009999
        9990009999999000000009999999099999990000000000999999999999900000
        0000000999999999990000000000000099999999900000000000000009999999
        0000000000000000999999999000000000000009999999999900000000000099
        9999999999900000000009999999099999990000000099999990009999999000
        0000999999000009999990000000999990000000999990000000099900000000
        099900000000}
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = clWhite
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      NumGlyphs = 1
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      Transparent = True
      OnClick = btnExitClick
    end
  end
  object FileBrowser: TMfLWFileBrowser
    Left = 308
    Top = 4
  end
  object PlaylistBrowser: TMfLWFileBrowser
    FileFilter = fbxPlayList
    Title = 'Import M3U8 playlist'
    Left = 226
    Top = 4
  end
end
