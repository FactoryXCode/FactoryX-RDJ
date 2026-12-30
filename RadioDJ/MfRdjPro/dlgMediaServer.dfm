object frmMediaServer: TfrmMediaServer
  Left = 0
  Top = 0
  Margins.Left = 0
  Margins.Top = 0
  Margins.Right = 0
  Margins.Bottom = 0
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Media Server'
  ClientHeight = 683
  ClientWidth = 845
  Color = clWindow
  Ctl3D = False
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poMainFormCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object pnlRdjProControl: TPanel
    Left = 0
    Top = 37
    Width = 845
    Height = 646
    Align = alClient
    BevelOuter = bvNone
    Color = 5850948
    ParentBackground = False
    ShowCaption = False
    TabOrder = 1
    object pnlRdjProPreviewHost: TPanel
      Left = 0
      Top = 163
      Width = 845
      Height = 459
      Align = alClient
      BevelOuter = bvNone
      Color = 9216
      ParentBackground = False
      ShowCaption = False
      TabOrder = 1
      object imgRdjProStaticPreview: TImage
        Left = 0
        Top = 0
        Width = 845
        Height = 459
        Align = alClient
        Center = True
        Proportional = True
        Stretch = True
        ExplicitTop = 2
      end
    end
    object pnlBottom: TPanel
      Left = 0
      Top = 622
      Width = 845
      Height = 24
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alBottom
      BevelOuter = bvNone
      Color = 9216
      DoubleBuffered = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentBackground = False
      ParentDoubleBuffered = False
      ParentFont = False
      TabOrder = 2
      object lblRecorderStatus: TLabel
        AlignWithMargins = True
        Left = 394
        Top = 2
        Width = 449
        Height = 20
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Align = alClient
        AutoSize = False
        Caption = 'Video Ofline'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 13229826
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = True
        WordWrap = True
        ExplicitTop = 5
        ExplicitWidth = 395
      end
      object lblIcecastServerStatus: TLabel
        AlignWithMargins = True
        Left = 2
        Top = 2
        Width = 388
        Height = 20
        Margins.Left = 2
        Margins.Top = 2
        Margins.Right = 2
        Margins.Bottom = 2
        Align = alLeft
        AutoSize = False
        Caption = 'Broadcast Ofline'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 13229826
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Transparent = True
        WordWrap = True
        ExplicitLeft = 11
        ExplicitTop = 5
        ExplicitHeight = 24
      end
    end
    object pnlRdjProControls: TPanel
      Left = 0
      Top = 0
      Width = 845
      Height = 163
      Align = alTop
      BevelOuter = bvNone
      Color = 9598320
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      ShowCaption = False
      TabOrder = 0
      object pnlRecorderCtrl: TPanel
        Left = 0
        Top = 45
        Width = 845
        Height = 118
        Align = alClient
        BevelOuter = bvNone
        Caption = 'pnlRecorderCtrl'
        Color = 5850948
        ParentBackground = False
        ShowCaption = False
        TabOrder = 2
        object Bevel1: TBevel
          Left = 11
          Top = 16
          Width = 774
          Height = 56
        end
        object Label3: TLabel
          Left = 237
          Top = 31
          Width = 83
          Height = 17
          Hint = 'Enter a file name without extension.'
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'FileName:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
        end
        object lblFileExt: TLabel
          Left = 678
          Top = 31
          Width = 29
          Height = 16
          Hint = 'Enter a file name without extension.'
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Caption = '.mp4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object lblRecTime: TLabel
          Left = 0
          Top = 90
          Width = 845
          Height = 28
          Align = alBottom
          Alignment = taCenter
          AutoSize = False
          Caption = 'Recorded: 00:00:00.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -16
          Font.Name = 'Terminal'
          Font.Style = [fsBold]
          ParentFont = False
          ExplicitTop = 92
        end
        object edRdjProRecFileName: TEdit
          Left = 324
          Top = 30
          Width = 354
          Height = 20
          Hint = 'Enter a recording filename (No path)'
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Alignment = taRightJustify
          AutoSize = False
          BevelInner = bvNone
          BevelOuter = bvNone
          BorderStyle = bsNone
          Color = 9216
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          MaxLength = 30
          ParentFont = False
          TabOrder = 0
          Text = 'RdjPro_recording'
        end
        object btnRdjProRecord: TMPxpButton
          Left = 19
          Top = 21
          Width = 94
          Height = 40
          Hint = 'Start/stop recording.'
          Alignment = taCenter
          Caption = 'Start'
          Color = clMaroon
          ColorWhenDown = clRed
          ColorWhenUp = clMaroon
          Behavior = bbCheckBox
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          TabStop = True
          ShowFocusRect = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMoneyGreen
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = False
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          LightColor = clRed
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clAqua
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = btnRdjProRecordClick
        end
        object chkRecordVideoOnly: TMPxpButton
          Left = 119
          Top = 21
          Width = 100
          Height = 40
          Hint = 'Record video only.'
          Alignment = taCenter
          Caption = 'Video Only'
          Color = 6899524
          ColorWhenDown = 10045252
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clAqua
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clSkyBlue
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = chkRecordVideoOnlyClick
        end
      end
      object pnlCastCtrl: TPanel
        Left = 0
        Top = 45
        Width = 845
        Height = 118
        Align = alClient
        Color = 4865081
        ParentBackground = False
        TabOrder = 3
        object Bevel4: TBevel
          Left = 4
          Top = 5
          Width = 835
          Height = 51
        end
        object lblCastDevice: TLabel
          Left = 11
          Top = 22
          Width = 26
          Height = 15
          Caption = 'Cast:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCastState: TLabel
          Left = 388
          Top = 11
          Width = 444
          Height = 36
          AutoSize = False
          Caption = 'Not connected'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 13229826
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          WordWrap = True
        end
        object Bevel5: TBevel
          Left = 4
          Top = 62
          Width = 835
          Height = 55
        end
        object cmbCastDevices: TComboBox
          Left = 43
          Top = 19
          Width = 233
          Height = 22
          Style = csOwnerDrawFixed
          Color = 9216
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = cmbCastDevicesChange
        end
        object btnCastDiscover: TMPxpButton
          Left = 281
          Top = 10
          Width = 91
          Height = 41
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Alignment = taCenter
          AllowAllUp = True
          Caption = 'Discover...'
          Color = 5914932
          ColorWhenDown = 11363625
          ColorWhenUp = 5914932
          Behavior = bbPushButton
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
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
          ParentColor = False
          ParentFont = False
          ShadowColor = clSkyBlue
          Transparent = True
          OnClick = btnCastDiscoverClick
        end
        object btnCastLive: TMPxpButton
          Left = 12
          Top = 67
          Width = 90
          Height = 41
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Alignment = taCenter
          AllowAllUp = True
          Caption = 'Cast live'
          Color = 5914932
          ColorWhenDown = 11363625
          ColorWhenUp = 5914932
          Behavior = bbPushButton
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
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
          ParentColor = False
          ParentFont = False
          ShadowColor = clSkyBlue
          Style = bsModern
          Transparent = True
          OnClick = btnCastLiveClick
        end
        object btnCastStop: TMPxpButton
          Left = 117
          Top = 67
          Width = 90
          Height = 41
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Alignment = taCenter
          AllowAllUp = True
          Caption = 'Stop'
          Color = 5914932
          ColorWhenDown = 11363625
          ColorWhenUp = 5914932
          Behavior = bbPushButton
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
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
          ParentColor = False
          ParentFont = False
          ShadowColor = clSkyBlue
          Style = bsModern
          Transparent = True
          OnClick = btnCastStopClick
        end
        object trkCastVolume: TMfTrackBar
          Left = 318
          Top = 67
          Width = 437
          Height = 40
          TabOrder = 4
          Color = 4865081
          ParentColor = False
          Position = 75
          ThumbWidth = 60
          ThumbHeight = 40
          TransparentColor = clBlack
          ThumbPictureHorz.Data = {
            07544269746D617012010000424D120100000000000076000000280000001300
            00000D00000001000400000000009C000000330B0000330B0000100000001000
            000000000000959595009B9B9B00A2A2A200B9B9B900C4C4C400FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00055555554445555555000000531425454045452413500000531425454045
            4524135000005314254540454524135000005314254540454524135000005314
            2545404545241350000053142545404545241350000053142545404545241350
            0000531425454045452413500000531425454045452413500000531425454045
            452413500000531425454045452413500000055555554445555555000000}
          StretchBackground = False
          ShowTicks = True
          TickCount = 21
          TickLabelMode = tlDb
          DbFloor = -50.000000000000000000
          DbCeil = 6.000000000000000000
          TickColor = clAqua
          TickLabelsVisible = False
          TickPlacementH = tphBoth
          TickPlacementV = tpvBoth
          OnChange = trkCastVolumeChange
        end
        object chkCastMuted: TMPxpButton
          Left = 765
          Top = 67
          Width = 68
          Height = 45
          Alignment = taCenter
          Caption = 'Mute'
          Color = 6899524
          ColorWhenDown = 10045252
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clAqua
          ParentColor = False
          ParentFont = False
          ShadowColor = clSkyBlue
          SlowDecease = True
          WordWrap = True
          OnClick = chkCastMutedClick
        end
        object StaticText1: TStaticText
          Left = 262
          Top = 78
          Width = 45
          Height = 19
          ParentCustomHint = False
          Alignment = taRightJustify
          BevelInner = bvNone
          BevelOuter = bvNone
          Caption = 'Volume'
          Color = 4865081
          DoubleBuffered = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentColor = False
          ParentDoubleBuffered = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 6
          Transparent = False
          StyleElements = [seFont]
        end
      end
      object pnlServerCtrl: TPanel
        Left = 0
        Top = 45
        Width = 845
        Height = 118
        Align = alClient
        BevelKind = bkSoft
        BorderStyle = bsSingle
        Caption = 'pnlServerCtrl'
        Color = 5850948
        ParentBackground = False
        ShowCaption = False
        TabOrder = 0
        object Bevel3: TBevel
          Left = 12
          Top = 24
          Width = 119
          Height = 63
        end
        object Bevel2: TBevel
          Left = 137
          Top = 24
          Width = 228
          Height = 62
        end
        object Label1: TLabel
          Left = 145
          Top = 13
          Width = 50
          Height = 20
          Alignment = taCenter
          AutoSize = False
          Caption = 'Video'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object Label2: TLabel
          Left = 20
          Top = 13
          Width = 65
          Height = 20
          Alignment = taCenter
          AutoSize = False
          Caption = 'Transmit'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object chkBroadcast: TMPxpButton
          Left = 22
          Top = 39
          Width = 100
          Height = 40
          Hint = 'Start/Stop Broadcasing'
          Alignment = taCenter
          Caption = 'Broadcast'
          Color = 6899524
          ColorWhenDown = 10045252
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clAqua
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clSkyBlue
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = chkBroadcastClick
        end
        object chkRdjProCamera: TMPxpButton
          Left = 145
          Top = 39
          Width = 100
          Height = 40
          Hint = 'Start/stop camera preview.'
          Alignment = taCenter
          Caption = 'Camera'
          Color = 6899524
          ColorWhenDown = 10045252
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clAqua
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clSkyBlue
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = chkRdjProCameraClick
        end
        object chkRdjProStaticImage: TMPxpButton
          Left = 256
          Top = 39
          Width = 100
          Height = 40
          Hint = 'Use a static image instead of the camera.'
          Alignment = taCenter
          Caption = 'Static Image'
          Color = 6899524
          ColorWhenDown = 10045252
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -11
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clAqua
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clSkyBlue
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = chkRdjProStaticImageClick
        end
        object memLog: TMemo
          Left = 374
          Top = 1
          Width = 464
          Height = 110
          Align = alRight
          Color = 9216
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 9889633
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ScrollBars = ssVertical
          TabOrder = 3
          OnChange = memLogChange
        end
      end
      object pnlTabs: TPanel
        Left = 0
        Top = 0
        Width = 845
        Height = 45
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        BevelKind = bkSoft
        BevelOuter = bvSpace
        Color = 9598320
        ParentBackground = False
        ShowCaption = False
        TabOrder = 1
        object chkServerCtrl: TMPxpButton
          Left = 8
          Top = 4
          Width = 107
          Height = 38
          Alignment = taCenter
          Caption = 'Server'
          Color = 6899524
          ColorWhenDown = 6899524
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          Checked = True
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clSkyBlue
          ParentColor = False
          ParentFont = False
          ShadowColor = clAqua
          SlowDecease = True
          WordWrap = True
          OnClick = chkServerCtrlClick
        end
        object chkRecorderCtrl: TMPxpButton
          Left = 221
          Top = 4
          Width = 107
          Height = 38
          Alignment = taCenter
          Caption = 'Recorder'
          Color = 6899524
          ColorWhenDown = 6899524
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clSkyBlue
          ParentColor = False
          ParentFont = False
          ShadowColor = clAqua
          SlowDecease = True
          WordWrap = True
          OnClick = chkRecorderCtrlClick
        end
        object chkCastCtrl: TMPxpButton
          Left = 115
          Top = 4
          Width = 107
          Height = 38
          Hint = 'Stream to a Chromecast device'
          Alignment = taCenter
          Caption = 'Cast'
          Color = 6899524
          ColorWhenDown = 6899524
          ColorWhenUp = 6899524
          Behavior = bbCheckBox
          GlyphUnchecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            1900001900000019190019000000190019001919000060606000607E6000956B
            430000005C002F0000001D00000002000000020002000000130000002F000200
            2F00000042000000420000005C0000005C0000025C0000026F00001D7800132F
            7800002F8B001D5393002F5393002F669C0042669C005C789C007893A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
            A500A5A5A500A5A5A500A5A5A500A5A5A50095A1A500413C3C00191919000000
            A50000A5000000A5A500A5000000A500A500A5A50000A5A5A500000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          GlyphChecked.Data = {
            C6040000424DC60400000000000036040000280000000C0000000C0000000100
            08000000000090000000230B0000230B00000001000000010000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A600004ABD0094081800841839006B184A006B296B0042297B00524A94006B4A
            94001839A5001842A500004ABD00315ABD005A6BBD00296BCE005A84D6007B94
            D6005A94E70084B5EF0094B5EF0094C6F700A5C6F700BDD6F700D6EFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
            00000000000000000010151717151000000000001116181A1A18161100000010
            16191C1E1E1C191610000015181B1F20201F1B18150000171A1D202121201D1A
            170000171A1D202121201D1A17000015181B1F20201F1B181500001016191C1E
            1E1C1916100000001116181A1A18161100000000001015171715100000000000
            00000000000000000000}
          ImageIndexUnchecked = 0
          ImageIndexChecked = 0
          ShowFocusRect = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clAqua
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          GlyphTransparentColor = clBlack
          GlyphTransparent = True
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -18
          HotTrackFont.Name = 'Segoe UI'
          HotTrackFont.Style = []
          Layout = blGlyphTop
          LightColor = clSkyBlue
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShadowColor = clAqua
          ShowHint = True
          SlowDecease = True
          WordWrap = True
          OnClick = chkCastCtrlClick
        end
      end
    end
  end
  object pnlCaption: TPanel
    Left = 0
    Top = 0
    Width = 845
    Height = 37
    Align = alTop
    Alignment = taLeftJustify
    Color = 4865081
    ParentBackground = False
    TabOrder = 0
    OnMouseDown = pnlCaptionMouseDown
    object shpOnAirCap: TShape
      Left = 167
      Top = 5
      Width = 108
      Height = 28
      Brush.Color = 5850948
      Pen.Color = 5668864
      Pen.Width = 3
      OnMouseDown = pnlCaptionMouseDown
    end
    object lblCaption: TLabel
      Left = 1
      Top = 1
      Width = 161
      Height = 35
      Hint = 'Master deck'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 'Media Server Control'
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
    object shpOnAir: TShape
      Left = 171
      Top = 9
      Width = 100
      Height = 20
      Cursor = crDrag
      Brush.Style = bsClear
      Pen.Color = 5668864
      OnMouseDown = pnlCaptionMouseDown
    end
    object lblOnAir: TLabel
      Left = 173
      Top = 11
      Width = 98
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = 'ON AIR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      OnMouseDown = pnlCaptionMouseDown
    end
    object shpRecordingCap: TShape
      Left = 395
      Top = 5
      Width = 108
      Height = 28
      Brush.Color = 5850948
      Pen.Color = 5668864
      Pen.Width = 3
      OnMouseDown = pnlCaptionMouseDown
    end
    object shpRecording: TShape
      Left = 399
      Top = 9
      Width = 100
      Height = 20
      Brush.Style = bsClear
      Pen.Color = 5668864
      OnMouseDown = pnlCaptionMouseDown
    end
    object lblRecording: TLabel
      Left = 397
      Top = 11
      Width = 99
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'REC OFF'
      Color = 4865081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
      OnMouseDown = pnlCaptionMouseDown
    end
    object shpBcLocked: TShape
      Left = 281
      Top = 5
      Width = 108
      Height = 28
      Brush.Style = bsClear
      Pen.Color = clLime
      Pen.Width = 3
      OnMouseDown = pnlCaptionMouseDown
    end
    object shpBcLockedCap: TShape
      Left = 285
      Top = 9
      Width = 100
      Height = 20
      Cursor = crDrag
      Brush.Style = bsClear
      Pen.Color = clLime
      OnMouseDown = pnlCaptionMouseDown
    end
    object lblLockBC: TLabel
      Left = 286
      Top = 11
      Width = 99
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = 'LOCKED'
      Color = 9557760
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clLime
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
      OnMouseDown = pnlCaptionMouseDown
    end
    object lblBroadcastHealth: TLabel
      Left = 509
      Top = 11
      Width = 257
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = 'HEALTH: IDLE'
      Color = 4865081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5668864
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
      OnMouseDown = pnlCaptionMouseDown
    end
    object btnHide: TMPxpButton
      Left = 788
      Top = 1
      Width = 56
      Height = 35
      Hint = 'Hide this window.'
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
      OnClick = btnHideClick
      ExplicitLeft = 787
      ExplicitTop = 0
    end
  end
  object tmrTime: TTimer
    Enabled = False
    Interval = 10
    OnTimer = tmrTimeTimer
    Left = 622
    Top = 694
  end
  object FileBrowser: TMfLWFileBrowser
    FileFilter = fbxGraphics
    Title = 'Select an artwork image'
    Left = 288
    Top = 180
  end
end
