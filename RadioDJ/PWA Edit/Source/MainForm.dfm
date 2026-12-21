object PwaEditForm: TPwaEditForm
  Left = 0
  Top = 0
  Caption = 'FactoryX PWA Edit 1.3.0'
  ClientHeight = 706
  ClientWidth = 1040
  Color = clBtnFace
  Constraints.MinHeight = 720
  Constraints.MinWidth = 1000
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  PrintScale = poNone
  Scaled = False
  ShowHint = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 17
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1040
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      1040
      52)
    object btnOpenWebsite: TButton
      Left = 12
      Top = 10
      Width = 150
      Height = 32
      Hint = 
        'Browse website folders with index.html visible and required. Ent' +
        'er a known UNC path to open a server folder directly; scan the n' +
        'etwork only when needed.'
      Caption = 'Open website...'
      TabOrder = 0
      OnClick = OpenWebsiteClick
    end
    object btnLoadTheme: TButton
      Left = 170
      Top = 10
      Width = 130
      Height = 32
      Hint = 
        'Load a saved .fxpwa.json theme. Unsaved changes can be saved fir' +
        'st.'
      Caption = 'Load theme...'
      TabOrder = 1
      OnClick = LoadThemeClick
    end
    object btnSaveTheme: TButton
      Left = 308
      Top = 10
      Width = 130
      Height = 32
      Hint = 
        'Save theme settings. Selected image files remain linked; use a p' +
        'ortable theme to include copies.'
      Caption = 'Save theme...'
      TabOrder = 2
      OnClick = SaveThemeClick
    end
    object btnDefaults: TButton
      Left = 446
      Top = 10
      Width = 110
      Height = 32
      Hint = 
        'Restore factory settings and original website images. Undo can r' +
        'estore the previous theme.'
      Caption = 'Defaults'
      TabOrder = 3
      OnClick = DefaultsClick
    end
    object btnUndo: TButton
      Left = 568
      Top = 10
      Width = 92
      Height = 32
      Hint = 
        'Undo the last theme change (Ctrl+Z). Up to 100 changes are retai' +
        'ned for this editing session.'
      Caption = 'Undo'
      TabOrder = 4
      OnClick = UndoClick
    end
    object btnRedo: TButton
      Left = 668
      Top = 10
      Width = 92
      Height = 32
      Hint = 
        'Restore an undone change (Ctrl+Y or Ctrl+Shift+Z). A new edit re' +
        'places the redo branch.'
      Caption = 'Redo'
      TabOrder = 5
      OnClick = RedoClick
    end
    object btnHelp: TButton
      Left = 904
      Top = 10
      Width = 120
      Height = 32
      Hint = 'Open the illustrated user manual (F1).'
      Anchors = [akTop, akRight]
      Caption = 'User manual'
      TabOrder = 6
      OnClick = HelpClick
    end
  end
  object pnlSource: TPanel
    Left = 0
    Top = 52
    Width = 1040
    Height = 76
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      1040
      76)
    object lblSource: TLabel
      Left = 14
      Top = 4
      Width = 88
      Height = 17
      Caption = 'Source website'
    end
    object lblProfile: TLabel
      Left = 14
      Top = 53
      Width = 231
      Height = 17
      Caption = 'Template: open an RDJ or RDJ Pro PWA'
    end
    object edSource: TEdit
      Left = 14
      Top = 24
      Width = 1010
      Height = 25
      Hint = 'The opened source website. Export writes a separate copy.'
      Anchors = [akLeft, akTop, akRight]
      ReadOnly = True
      TabOrder = 0
      TextHint = 'Open the folder containing the PWA index.html'
    end
  end
  object pnlWorkspace: TPanel
    Left = 0
    Top = 128
    Width = 1040
    Height = 490
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Right = 12
    TabOrder = 2
    object Splitter: TSplitter
      Left = 468
      Top = 0
      Width = 6
      Height = 490
      MinSize = 440
    end
    object Pages: TPageControl
      Left = 12
      Top = 0
      Width = 456
      Height = 490
      ActivePage = tabStyle
      Align = alLeft
      TabOrder = 0
      object tabStyle: TTabSheet
        Caption = 'Colours and layout'
        object lblName: TLabel
          Left = 16
          Top = 18
          Width = 60
          Height = 17
          Caption = 'App name'
        end
        object lblFont: TLabel
          Left = 16
          Top = 58
          Width = 25
          Height = 17
          Caption = 'Font'
        end
        object lblBackground: TLabel
          Left = 16
          Top = 104
          Width = 103
          Height = 17
          Caption = 'Page background'
        end
        object lblPanel: TLabel
          Left = 16
          Top = 144
          Width = 31
          Height = 17
          Caption = 'Panel'
        end
        object lblText: TLabel
          Left = 16
          Top = 184
          Width = 23
          Height = 17
          Caption = 'Text'
        end
        object lblMuted: TLabel
          Left = 16
          Top = 224
          Width = 86
          Height = 17
          Caption = 'Secondary text'
        end
        object lblAccent: TLabel
          Left = 16
          Top = 264
          Width = 38
          Height = 17
          Caption = 'Accent'
        end
        object lblLive: TLabel
          Left = 16
          Top = 304
          Width = 77
          Height = 17
          Caption = 'Live indicator'
        end
        object lblRadius: TLabel
          Left = 16
          Top = 344
          Width = 106
          Height = 17
          Caption = 'Corner radius (px)'
        end
        object lblSpacing: TLabel
          Left = 16
          Top = 384
          Width = 103
          Height = 17
          Caption = 'Card spacing (px)'
        end
        object lblStyleHint: TLabel
          Left = 16
          Top = 424
          Width = 410
          Height = 26
          AutoSize = False
          Caption = 'These settings apply to the supported FactoryX PWA templates.'
          WordWrap = True
        end
        object edName: TEdit
          Left = 182
          Top = 14
          Width = 244
          Height = 25
          Hint = 
            'App name for the browser title and root PWA manifest. Live show ' +
            'names and DJ metadata are controlled by RDJ.'
          MaxLength = 80
          TabOrder = 0
          OnChange = ThemeChange
        end
        object cbFont: TComboBox
          Left = 182
          Top = 54
          Width = 244
          Height = 25
          Hint = 'Choose a supported system font for the PWA.'
          Style = csDropDownList
          TabOrder = 1
          OnChange = ThemeChange
          Items.Strings = (
            'Arial'
            'Segoe UI'
            'Tahoma'
            'Verdana'
            'Georgia')
        end
        object cbBackground: TColorBox
          Left = 182
          Top = 100
          Width = 244
          Height = 22
          Hint = 'Page background colour. Choose Custom for a specific colour.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 2
          OnChange = ThemeChange
        end
        object cbPanel: TColorBox
          Left = 182
          Top = 140
          Width = 244
          Height = 22
          Hint = 'Background colour for supported cards and panels.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 3
          OnChange = ThemeChange
        end
        object cbText: TColorBox
          Left = 182
          Top = 180
          Width = 244
          Height = 22
          Hint = 
            'Main text colour. Review contrast against both the page and pane' +
            'ls.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 4
          OnChange = ThemeChange
        end
        object cbMuted: TColorBox
          Left = 182
          Top = 220
          Width = 244
          Height = 22
          Hint = 
            'Secondary text colour. Check that smaller labels remain readable' +
            '.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 5
          OnChange = ThemeChange
        end
        object cbAccent: TColorBox
          Left = 182
          Top = 260
          Width = 244
          Height = 22
          Hint = 'Accent colour for supported highlights and links.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 6
          OnChange = ThemeChange
        end
        object cbLive: TColorBox
          Left = 182
          Top = 300
          Width = 244
          Height = 22
          Hint = 'Colour for supported live indicators.'
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 7
          OnChange = ThemeChange
        end
        object seRadius: TSpinEdit
          Left = 182
          Top = 340
          Width = 100
          Height = 27
          Hint = 'Rounded corner radius in pixels, from 0 to 60.'
          MaxValue = 60
          MinValue = 0
          TabOrder = 8
          Value = 22
          OnChange = ThemeChange
        end
        object seSpacing: TSpinEdit
          Left = 182
          Top = 380
          Width = 100
          Height = 27
          Hint = 'Supported card padding in pixels, from 0 to 48.'
          MaxValue = 48
          MinValue = 0
          TabOrder = 9
          Value = 24
          OnChange = ThemeChange
        end
      end
      object tabImages: TTabSheet
        Caption = 'Images'
        ImageIndex = 1
        object lblImagesHint: TLabel
          Left = 14
          Top = 354
          Width = 412
          Height = 96
          AutoSize = False
          Caption = 
            'Double-click an image row to choose a replacement. Icons are fit' +
            'ted to 192 x 192 or 512 x 512 during export. The banner can incl' +
            'ude your station logo. The separate logo is used only where the ' +
            'template references it.'
          WordWrap = True
        end
        object grdImages: TStringGrid
          Left = 0
          Top = 0
          Width = 448
          Height = 286
          Align = alTop
          ColCount = 2
          DefaultColWidth = 170
          DefaultRowHeight = 34
          FixedCols = 0
          RowCount = 7
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
          TabOrder = 0
          OnDblClick = ImageDoubleClick
          OnSelectCell = ImageSelectCell
        end
        object pnlImageButtons: TPanel
          Left = 0
          Top = 286
          Width = 448
          Height = 52
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object btnChooseImage: TButton
            Left = 10
            Top = 10
            Width = 160
            Height = 32
            Hint = 
              'Replace the selected image slot with a PNG, JPEG, GIF or BMP up ' +
              'to 8192 x 8192 pixels.'
            Caption = 'Choose image...'
            TabOrder = 0
            OnClick = ChooseImageClick
          end
          object btnKeepOriginal: TButton
            Left = 180
            Top = 10
            Width = 160
            Height = 32
            Hint = 
              'Remove this replacement and keep the source website image. Undo ' +
              'restores the selection.'
            Caption = 'Use original image'
            TabOrder = 1
            OnClick = KeepOriginalClick
          end
        end
      end
      object tabTools: TTabSheet
        Caption = 'Presets and checks'
        object grpPresets: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 442
          Height = 122
          Align = alTop
          Caption = 'Choose a starting look'
          TabOrder = 0
          object lblPresetHint: TLabel
            Left = 12
            Top = 65
            Width = 410
            Height = 44
            AutoSize = False
            Caption = 
              'Presets change colours, font and layout. Your station name and s' +
              'elected images stay in place.'
            WordWrap = True
          end
          object cbPreset: TComboBox
            Left = 12
            Top = 26
            Width = 234
            Height = 25
            Hint = 
              'Select a preset, then choose Apply preset. Selecting a name alon' +
              'e changes nothing.'
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 0
            Text = 'Night Wave'
            Items.Strings = (
              'Night Wave'
              'Amber Studio'
              'Signal Red'
              'Daylight')
          end
          object btnApplyPreset: TButton
            Left = 256
            Top = 24
            Width = 166
            Height = 30
            Hint = 
              'Apply preset colours, font and layout. The app name and selected' +
              ' replacement images are preserved. Undo restores the previous ap' +
              'pearance.'
            Caption = 'Apply preset'
            TabOrder = 1
            OnClick = ApplyPresetClick
          end
        end
        object grpPortable: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 317
          Width = 442
          Height = 138
          Align = alBottom
          Caption = 'Share or archive a theme'
          TabOrder = 2
          object lblPortableHint: TLabel
            Left = 12
            Top = 65
            Width = 410
            Height = 58
            AutoSize = False
            Caption = 
              'Copy the entire portable folder when sharing. Load its theme.fxp' +
              'wa.json on another computer and open a compatible PWA template.'
            WordWrap = True
          end
          object btnPortable: TButton
            Left = 12
            Top = 25
            Width = 220
            Height = 30
            Hint = 
              'Save theme.fxpwa.json and copies of selected replacement images ' +
              'to a new empty folder outside the source website. The current ed' +
              'iting session stays unchanged.'
            Caption = 'Save portable theme...'
            TabOrder = 0
            OnClick = PortableClick
          end
        end
        object grpReadability: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 131
          Width = 442
          Height = 180
          Align = alClient
          Caption = 'Colour contrast - live feedback'
          Padding.Left = 8
          Padding.Top = 4
          Padding.Right = 8
          Padding.Bottom = 6
          TabOrder = 1
          object mmoReadability: TMemo
            Left = 10
            Top = 23
            Width = 422
            Height = 149
            Hint = 
              'Approximate contrast for selected flat colours. Text uses a 4.5:' +
              '1 reference; the live indicator uses 3:1. This is not a complete' +
              ' accessibility audit.'
            Align = alClient
            BorderStyle = bsNone
            ReadOnly = True
            ScrollBars = ssVertical
            TabOrder = 0
          end
        end
      end
    end
    object grpPreview: TGroupBox
      Left = 474
      Top = 0
      Width = 554
      Height = 490
      Align = alClient
      Caption = 'Selected image'
      Padding.Left = 12
      Padding.Top = 8
      Padding.Right = 12
      Padding.Bottom = 8
      TabOrder = 1
      object imgPreview: TImage
        Left = 14
        Top = 27
        Width = 526
        Height = 343
        Align = alClient
        Center = True
        Proportional = True
        Stretch = True
      end
      object pnlImageInfo: TPanel
        Left = 14
        Top = 370
        Width = 526
        Height = 110
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 0
        object lblImageInfo: TLabel
          Left = 0
          Top = 0
          Width = 526
          Height = 110
          Align = alClient
          AutoSize = False
          Caption = 'Choose a row on the Images tab.'
          Layout = tlCenter
          WordWrap = True
        end
      end
    end
  end
  object pnlActions: TPanel
    Left = 0
    Top = 618
    Width = 1040
    Height = 66
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    DesignSize = (
      1040
      66)
    object lblExportHint: TLabel
      Left = 394
      Top = 10
      Width = 624
      Height = 44
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 
        'Export to a new empty folder. Review the copy, then deploy it us' +
        'ing your normal web-server process.'
      WordWrap = True
    end
    object btnPreview: TButton
      Left = 14
      Top = 10
      Width = 174
      Height = 34
      Hint = 
        'Open the complete PWA with sample data. Keep the tab open: colou' +
        'rs, images and layout refresh automatically. Click again to rere' +
        'ad externally changed source files.'
      Caption = 'Preview full PWA'
      TabOrder = 0
      OnClick = PreviewClick
    end
    object btnExport: TButton
      Left = 198
      Top = 10
      Width = 174
      Height = 34
      Hint = 
        'Export the themed website to a new empty folder outside the sour' +
        'ce. Deploy this copy separately.'
      Caption = 'Export PWA copy...'
      TabOrder = 1
      OnClick = ExportClick
    end
  end
  object Status: TStatusBar
    Left = 0
    Top = 684
    Width = 1040
    Height = 22
    Panels = <>
    SimplePanel = True
    SimpleText = 'Open an RDJ or RDJ Pro PWA website folder to begin.'
  end
  object WebsiteBrowser: TMfLWFileBrowser
    FileFilter = fbxPlayList
    Title = 'Choose a website folder - index.html must be present'
    CustomFilter = 'Website entry (index.html)|index.html|All files (*.*)|*.*'
    SelectFolder = True
    RequiredFile = 'index.html'
    FastNetworkBrowsing = True
    Left = 746
    Top = 64
  end
  object ImageBrowser: TMfLWFileBrowser
    FileFilter = fbxGraphics
    Title = 'Choose a replacement image'
    FastNetworkBrowsing = True
    Left = 662
    Top = 64
  end
  object ThemeBrowser: TMfLWFileBrowser
    FileFilter = fbxPlayList
    Title = 'Open a FactoryX theme'
    CustomFilter = 
      'FactoryX themes (*.fxpwa.json)|*.fxpwa.json|JSON files (*.json)|' +
      '*.json'
    FastNetworkBrowsing = True
    Left = 912
    Top = 64
  end
  object OutputBrowser: TMfLWFileBrowser
    FileFilter = fbxPlayList
    Title = 'Choose an empty output folder'
    CustomFilter = 'All files (*.*)|*.*'
    SelectFolder = True
    AllowCreateFolder = True
    FastNetworkBrowsing = True
    Left = 828
    Top = 64
  end
  object PreviewTimer: TTimer
    Enabled = False
    Interval = 200
    OnTimer = PreviewTimerTick
    Left = 812
    Top = 12
  end
  object SaveThemeDialog: TSaveDialog
    DefaultExt = 'fxpwa.json'
    Filter = 'FactoryX PWA theme (*.fxpwa.json)|*.fxpwa.json'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 556
    Top = 60
  end
end
