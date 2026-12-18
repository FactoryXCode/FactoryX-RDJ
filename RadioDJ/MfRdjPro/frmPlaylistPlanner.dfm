object frmPlaylistPlanner: TfrmPlaylistPlanner
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Playlist planner'
  ClientHeight = 1105
  ClientWidth = 1327
  Color = 5850948
  Constraints.MinHeight = 793
  Constraints.MinWidth = 1270
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  KeyPreview = True
  OldCreateOrder = True
  Position = poOwnerFormCenter
  ShowHint = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnHide = FormHide
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object pnlPlannerClient: TPanel
    Left = 0
    Top = 37
    Width = 1327
    Height = 1068
    Hint = 'Arrange playlists into a sequence or a clock-based schedule.'
    Align = alClient
    BevelOuter = bvNone
    Color = 5850948
    ParentBackground = False
    TabOrder = 0
    object lblStatus: TLabel
      Left = 0
      Top = 1020
      Width = 1327
      Height = 48
      Hint = 
        'Current playback or scheduling status. The selected grid row is ' +
        'the entry being edited, not necessarily the one playing.'
      Align = alBottom
      AutoSize = False
      Caption = 
        'Select playlists and save the plan. Starting or arming uses the ' +
        'selected channel.'
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9889633
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Layout = tlCenter
      ExplicitTop = 986
      ExplicitWidth = 1337
    end
    object pnlPlannerToolbar: TPanel
      Left = 0
      Top = 0
      Width = 1327
      Height = 217
      Hint = 'Select, save, check and control a plan.'
      Align = alTop
      BevelOuter = bvNone
      Color = 5850948
      ParentBackground = False
      TabOrder = 0
      object Bevel3: TBevel
        Left = 6
        Top = 148
        Width = 1325
        Height = 60
        Hint = 'Select the weekdays on which an armed schedule should repeat.'
      end
      object lblRepeatDays: TLabel
        Left = 10
        Top = 174
        Width = 72
        Height = 18
        Hint = 
          'Select future repeat days for timed plans. Start now also starts' +
          ' today even if today is unchecked. A 00:00 first entry starts at' +
          ' midnight on each selected day.'
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Repeat on:'
      end
      object lblRecurrenceHint: TLabel
        Left = 622
        Top = 174
        Width = 550
        Height = 18
        Hint = 
          'Timed plans keep weekday recurrence after Start now or Arm sched' +
          'ule. A selected next day restarts a 00:00 first entry at midnigh' +
          't. No days selected means one run.'
        AutoSize = False
        Caption = 
          'No days selected: once today. Timed plans repeat on selected day' +
          's.'
      end
      object Bevel1: TBevel
        Left = 6
        Top = 12
        Width = 1325
        Height = 60
        Hint = 'Select a saved plan or create, save, delete and check a plan.'
      end
      object Bevel2: TBevel
        Left = 6
        Top = 80
        Width = 1325
        Height = 60
        Hint = 'Choose a playback channel and control the planned sequence.'
      end
      object Label1: TLabel
        Left = 10
        Top = 88
        Width = 120
        Height = 18
        Hint = 
          'Select future repeat days for timed plans. Start now also starts' +
          ' today even if today is unchecked. A 00:00 first entry starts at' +
          ' midnight on each selected day.'
        AutoSize = False
        Caption = 'Mixer Channel'
      end
      object Label2: TLabel
        Left = 10
        Top = 20
        Width = 120
        Height = 18
        Hint = 
          'Select future repeat days for timed plans. Start now also starts' +
          ' today even if today is unchecked. A 00:00 first entry starts at' +
          ' midnight on each selected day.'
        AutoSize = False
        Caption = 'Plan list'
      end
      object PlannerPlans: TComboBox
        Left = 10
        Top = 40
        Width = 230
        Height = 22
        Hint = 
          'Open a saved plan. Save your changes before choosing another pla' +
          'n.'
        Style = csOwnerDrawFixed
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnChange = SelectPlan
      end
      object PlannerName: TEdit
        Left = 250
        Top = 38
        Width = 300
        Height = 24
        Hint = 'Enter the name used to save and identify this plan.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'New plan'
        OnChange = Changed
      end
      object btnNewPlan: TMPxpButton
        Left = 560
        Top = 22
        Width = 80
        Height = 40
        Hint = 
          'Create a new plan. You will be asked before unsaved changes are ' +
          'discarded.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'New'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = NewPlan
      end
      object btnSavePlan: TMPxpButton
        Left = 646
        Top = 22
        Width = 80
        Height = 40
        Hint = 
          'Save this plan and pending entry edits. A running plan uses the ' +
          'changes after you restart or rearm it.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Save'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = SavePlan
      end
      object btnDeletePlan: TMPxpButton
        Left = 732
        Top = 22
        Width = 80
        Height = 40
        Hint = 
          'Delete this saved plan after confirmation. Source playlists and ' +
          'media files are preserved.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Delete'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = DeletePlan
      end
      object btnCheckPlan: TMPxpButton
        Left = 818
        Top = 22
        Width = 80
        Height = 40
        Hint = 
          'Check plan settings, playlist contents and bumper/artwork file r' +
          'eferences. This does not save the plan or test every audio file.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Check plan'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        WordWrap = True
        OnClick = CheckPlan
      end
      object PlannerChannels: TComboBox
        Left = 10
        Top = 108
        Width = 130
        Height = 22
        Hint = 
          'Choose the channel this plan controls. Its existing output, volu' +
          'me and shuffle settings apply.'
        Style = csOwnerDrawFixed
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnChange = Changed
      end
      object btnStartNow: TMPxpButton
        Left = 152
        Top = 90
        Width = 80
        Height = 40
        Hint = 
          'Timed: join today'#39's active slot, then repeat on selected weekday' +
          's. A 00:00 first entry restarts at midnight if the next day is s' +
          'elected. Untimed: play once from entry 1.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Start now'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        WordWrap = True
        OnClick = StartNow
      end
      object btnArmSchedule: TMPxpButton
        Left = 238
        Top = 90
        Width = 80
        Height = 40
        Hint = 
          'Follow the clock and selected weekdays from the first run. A 00:' +
          '00 first entry restarts at midnight on selected days. No days se' +
          'lected means one run today.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Arm schedule'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        WordWrap = True
        OnClick = ArmSchedule
      end
      object btnStopPlan: TMPxpButton
        Left = 324
        Top = 90
        Width = 80
        Height = 40
        Hint = 
          'Cancel the plan and future runs. An active DJ break-in continues' +
          ' until its toggle is released. During a planned live show, live ' +
          'audio stays under DJ control.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Stop plan'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        WordWrap = True
        OnClick = StopPlan
      end
      object btnSkipEntry: TMPxpButton
        Left = 410
        Top = 90
        Width = 80
        Height = 40
        Hint = 
          'Release DJ break-in before skipping. Leaving live for automation' +
          ' stops live sources immediately; the next timed entry still wait' +
          's for its start.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Skip entry'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ParentShowHint = False
        ShadowColor = clSkyBlue
        ShowHint = True
        Style = bsModern
        WordWrap = True
        OnClick = SkipEntry
      end
      object btnRefreshPlaylists: TMPxpButton
        Left = 496
        Top = 90
        Width = 80
        Height = 40
        Hint = 
          'Reload available library playlists, then select the playlist you' +
          ' want to use.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Refresh playlists'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        WordWrap = True
        OnClick = RefreshPlaylists
      end
      object PlannerMon: TMPxpButton
        Left = 96
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Monday. If its first entry starts at 00' +
          ':00, it restarts at that day'#39's midnight. Overnight shows belong ' +
          'to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Mon'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerTue: TMPxpButton
        Left = 169
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Tuesday. If its first entry starts at 0' +
          '0:00, it restarts at that day'#39's midnight. Overnight shows belong' +
          ' to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Tue'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerWed: TMPxpButton
        Left = 242
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Wednesday. If its first entry starts at' +
          ' 00:00, it restarts at that day'#39's midnight. Overnight shows belo' +
          'ng to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Wed'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerThu: TMPxpButton
        Left = 316
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Thursday. If its first entry starts at ' +
          '00:00, it restarts at that day'#39's midnight. Overnight shows belon' +
          'g to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Thu'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerFri: TMPxpButton
        Left = 389
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Friday. If its first entry starts at 00' +
          ':00, it restarts at that day'#39's midnight. Overnight shows belong ' +
          'to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Fri'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerSat: TMPxpButton
        Left = 462
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Saturday. If its first entry starts at ' +
          '00:00, it restarts at that day'#39's midnight. Overnight shows belon' +
          'g to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Sat'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object PlannerSun: TMPxpButton
        Left = 536
        Top = 158
        Width = 59
        Height = 40
        Hint = 
          'Repeat the timed plan on Sunday. If its first entry starts at 00' +
          ':00, it restarts at that day'#39's midnight. Overnight shows belong ' +
          'to their start day.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Sun'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
    end
    object pnlEntryDetails: TPanel
      Left = 0
      Top = 663
      Width = 1327
      Height = 282
      Hint = 
        'Edit the selected entry, then click Apply entry; Add entry creat' +
        'es a new row.'
      Align = alBottom
      BevelOuter = bvNone
      Color = 5850948
      ParentBackground = False
      TabOrder = 2
      ExplicitTop = 665
      object lblEntryKind: TLabel
        Left = 10
        Top = 14
        Width = 62
        Height = 16
        Hint = 
          'Choose Playlist for automation or Live show for a fixed DJ slot.' +
          ' The MDI memo warns five minutes before each handover.'
        Caption = 'Entry type:'
        ParentShowHint = False
        ShowHint = True
      end
      object lblStartTime: TLabel
        Left = 270
        Top = 53
        Width = 130
        Height = 18
        Hint = 
          'Start in HH:MM. For a live show, the memo gives a five-minute DJ' +
          ' TAKEOVER countdown before automation stops.'
        AutoSize = False
        Caption = 'Start (HH:MM / blank)'
        ParentShowHint = False
        ShowHint = True
      end
      object lblEndTime: TLabel
        Left = 410
        Top = 53
        Width = 130
        Height = 18
        Hint = 
          'End in HH:MM; 00:00 is midnight. A live slot gives a five-minute' +
          ' warning before its automatic handover.'
        AutoSize = False
        Caption = 'End (HH:MM / blank)'
        ParentShowHint = False
        ShowHint = True
      end
      object lblFadeSeconds: TLabel
        Left = 780
        Top = 55
        Width = 90
        Height = 18
        Hint = 
          'Length of the fade before a timed entry ends, from 1 to 60 secon' +
          'ds.'
        AutoSize = False
        Caption = 'Fade seconds'
      end
      object lblShowTitle: TLabel
        Left = 10
        Top = 113
        Width = 330
        Height = 18
        Hint = 
          'Publish this show title when the entry starts. Blank keeps the c' +
          'urrent title.'
        AutoSize = False
        Caption = 'Show title (blank keeps current)'
      end
      object lblDjTitle: TLabel
        Left = 350
        Top = 113
        Width = 280
        Height = 18
        Hint = 
          'Publish this DJ or host name when the entry starts. Blank keeps ' +
          'the current value.'
        AutoSize = False
        Caption = 'DJ / host title (blank keeps current)'
      end
      object lblBumperFile: TLabel
        Left = 640
        Top = 113
        Width = 470
        Height = 18
        Hint = 
          'Optional recorded introduction played before this playlist and c' +
          'ounted within its time slot.'
        AutoSize = False
        Caption = 'Introduction bumper (optional audio file)'
      end
      object lblArtworkFile: TLabel
        Left = 10
        Top = 170
        Width = 1100
        Height = 18
        Hint = 
          'Show artwork to publish when the entry starts. Blank keeps the c' +
          'urrent artwork.'
        AutoSize = False
        Caption = 'Artwork (blank keeps current)'
      end
      object Label3: TLabel
        Left = 10
        Top = 53
        Width = 250
        Height = 21
        Hint = 
          'Choose the saved library playlist for this entry. The same playl' +
          'ist can appear more than once in a plan.'
        AutoSize = False
        Caption = 'Saved library playlists'
      end
      object Label4: TLabel
        Left = 550
        Top = 53
        Width = 220
        Height = 18
        Hint = 
          'Playlist entries only: finish the track or fade at the slot end.' +
          ' Live shows use a fixed deadline with a five-minute PLANNER TAKE' +
          'OVER warning.'
        AutoSize = False
        Caption = 'End policy'
      end
      object cbEntryKind: TComboBox
        Left = 90
        Top = 10
        Width = 170
        Height = 24
        Hint = 
          'Live show needs start/end times. DJ TAKEOVER warns before it sta' +
          'rts; PLANNER TAKEOVER warns before live sources stop and automat' +
          'ion resumes.'
        Style = csDropDownList
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ItemIndex = 0
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'Playlist'
        OnChange = EntryKindChanged
        Items.Strings = (
          'Playlist'
          'Live show')
      end
      object PlannerPlaylist: TComboBox
        Left = 10
        Top = 72
        Width = 250
        Height = 22
        Hint = 
          'Choose the saved library playlist for this entry. The same playl' +
          'ist can appear more than once in a plan.'
        Style = csOwnerDrawFixed
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnChange = Changed
      end
      object edtStartTime: TEdit
        Left = 270
        Top = 72
        Width = 130
        Height = 24
        Hint = 
          'Start in HH:MM. Live shows warn the DJ five minutes before this ' +
          'time. The DJ starts live inputs manually. Enter both times or le' +
          'ave both blank for an untimed playlist.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnChange = Changed
      end
      object edtEndTime: TEdit
        Left = 410
        Top = 72
        Width = 130
        Height = 24
        Hint = 
          'End in HH:MM; an earlier end belongs to the next day. At a live ' +
          'deadline, microphone, loopback and manual channels stop. The mem' +
          'o warns five minutes beforehand.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnChange = Changed
      end
      object cbEndPolicy: TComboBox
        Left = 550
        Top = 72
        Width = 220
        Height = 22
        Hint = 
          'Playlist entries only: finish the track or fade at the slot end.' +
          ' Live shows use a fixed deadline with a five-minute PLANNER TAKE' +
          'OVER warning.'
        Style = csOwnerDrawFixed
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ItemIndex = 0
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        Text = 'Finish current track'
        OnChange = Changed
        Items.Strings = (
          'Finish current track'
          'Fade at exact end time')
      end
      object edtFadeSeconds: TEdit
        Left = 780
        Top = 72
        Width = 90
        Height = 24
        Hint = 
          'Enter 1 to 60 seconds. Used by Fade at exact end time; keep a va' +
          'lid value for either end policy.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Text = '3'
        OnChange = Changed
      end
      object edtShowTitle: TEdit
        Left = 10
        Top = 132
        Width = 330
        Height = 24
        Hint = 
          'Show name used in handover notices and published when the entry ' +
          'starts. Blank keeps the current published title.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
        OnChange = Changed
      end
      object edtDjTitle: TEdit
        Left = 350
        Top = 132
        Width = 280
        Height = 24
        Hint = 
          'DJ or host name shown in live takeover notices and published whe' +
          'n the entry starts. Blank keeps the current published value.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        OnChange = Changed
      end
      object edtBumperFile: TEdit
        Left = 640
        Top = 132
        Width = 470
        Height = 24
        Hint = 
          'Path to an optional audio introduction. It plays before this pla' +
          'ylist and counts towards the entry time slot.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        OnChange = Changed
      end
      object btnBrowseBumper: TMPxpButton
        Left = 1120
        Top = 124
        Width = 80
        Height = 40
        Hint = 'Choose a recorded audio introduction for this entry.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Browse...'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = BrowseBumper
      end
      object edtArtworkFile: TEdit
        Left = 10
        Top = 189
        Width = 1100
        Height = 24
        Hint = 
          'Path to the show artwork image. Blank keeps the currently publis' +
          'hed artwork.'
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
        OnChange = Changed
      end
      object btnBrowseArtwork: TMPxpButton
        Left = 1120
        Top = 181
        Width = 80
        Height = 40
        Hint = 'Choose the artwork image to publish for this entry.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Browse...'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = BrowseArtwork
      end
      object btnAddEntry: TMPxpButton
        Left = 10
        Top = 229
        Width = 120
        Height = 40
        Hint = 
          'Append a new entry using the current fields. Does not replace th' +
          'e selected row.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Add entry'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = AddEntry
      end
      object btnApplyEntry: TMPxpButton
        Left = 140
        Top = 229
        Width = 120
        Height = 40
        Hint = 
          'Apply the current fields to the selected row. Click Save to stor' +
          'e the plan.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Apply entry'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = UpdateEntry
      end
      object btnRemoveEntry: TMPxpButton
        Left = 270
        Top = 229
        Width = 120
        Height = 40
        Hint = 
          'Remove the selected entry from this plan only. Its source playli' +
          'st and media files are preserved.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Remove entry'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = RemoveEntry
      end
      object btnMoveUp: TMPxpButton
        Left = 400
        Top = 229
        Width = 100
        Height = 40
        Hint = 'Move the selected entry one position earlier in the sequence.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Move up'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = MoveUp
      end
      object btnMoveDown: TMPxpButton
        Left = 510
        Top = 229
        Width = 100
        Height = 40
        Hint = 'Move the selected entry one position later in the sequence.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Move down'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbPushButton
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = MoveDown
      end
      object chkEnabled: TMPxpButton
        Left = 890
        Top = 56
        Width = 59
        Height = 40
        Hint = 
          'Include this entry in playback. Uncheck to keep the entry saved ' +
          'but skip it.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Enabled'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
      object chkRepeatToFill: TMPxpButton
        Left = 955
        Top = 56
        Width = 59
        Height = 40
        Hint = 
          'Repeat the playlist within its time slot; the bumper plays once.' +
          ' Weekday checkboxes control future daily runs. This option has n' +
          'o effect on untimed entries.'
        Alignment = taCenter
        AllowAllUp = True
        Caption = 'Fill'
        Color = 6303744
        ColorWhenDown = 11363625
        ColorWhenUp = 6303744
        ColorStyle = lcsQuicken
        Behavior = bbCheckBox
        GlyphUnchecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000330B0000330B00000001000000010000000000000000
          0C00000C0000000C0C000C0000000C000C000C0C000055555500557555008C61
          3800000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000060000006E00000078000000940000000000
          0000060000001A000000230000002C0000004000000049000000520000005C00
          0000650000006E0000007800000000000000060000001A000000230000003600
          00008B00000094000000400000009D0000009D0000009D0000009D0000009D00
          00009D0000009D0000009D1100009D1A00009D6E00009D5C00009D6500009D78
          00009D7800009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D9D009D9D
          9D009D9D9D009D9D9D009D9D9D009D9D9D008C999D00353131000C0C0C000000
          9D00009D0000009D9D009D0000009D009D009D9D00009D9D9D00000000000000
          00000000000000000016161616161600000000001616242B2B24161600000016
          16242F33332F241616000016172D343737342D17160000162A30383A3A38302A
          160000162A2D383939382D2A16000016172D343737342D171600001616172D2D
          2D2D171616000000161617181817161600000000001616161616160000000000
          00000000000000000000}
        GlyphChecked.Data = {
          C6040000424DC60400000000000036040000280000000C0000000C0000000100
          08000000000090000000230B0000230B00000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A600DE8C42004242390052423900634A42007B524200945A4200B56B4200BD6B
          4200C6734200CE7B4200DE8C4200AD634A00AD6B4A00C6734A00D67B4A00D684
          4A00DE8C4A00C6735200DEA55200E7A55200DEAD5200DEC66300DECE6B00E7D6
          7300EFEF9400FFFFB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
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
          0000000000000000001013191913100000000000121A1C1E1E1C1A1200000010
          1A1C1F20201F1C1A100000181C1F212222211F1C180000191E2022232322201E
          190000191E2022232322201E190000181C1F212222211F1C180000101A1C1F20
          201F1C1A10000000121A1C1E1E1C1A1200000000001013191913100000000000
          00000000000000000000}
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GlyphTransparentColor = clFuchsia
        GlyphTransparent = True
        HotTrackColor = 5850948
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWhite
        HotTrackFont.Height = -13
        HotTrackFont.Name = 'Tahoma'
        HotTrackFont.Style = []
        Layout = blGlyphTop
        LightColor = 12348265
        ParentColor = False
        ParentFont = False
        ShadowColor = clSkyBlue
        Style = bsModern
        OnClick = Changed
      end
    end
    object mmoHistory: TMemo
      Left = 0
      Top = 945
      Width = 1327
      Height = 75
      Hint = 
        'Recent planner activity, including starts, waits, skipped entrie' +
        's and errors. This is not a permanent history.'
      Align = alBottom
      Color = 5850948
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object PlannerGrid: TStringGrid
      Left = 0
      Top = 217
      Width = 1327
      Height = 446
      Align = alClient
      Color = 5850948
      ColCount = 10
      DefaultRowHeight = 20
      FixedColor = 5850948
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
      ParentShowHint = False
      ShowHint = False
      TabOrder = 1
      OnSelectCell = GridSelect
      ExplicitTop = 231
      ExplicitHeight = 432
      ColWidths = (
        50
        65
        190
        70
        70
        155
        180
        180
        180
        180)
    end
  end
  object pnlCaption: TPanel
    Left = 0
    Top = 0
    Width = 1327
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
    TabOrder = 1
    OnMouseDown = pnlCaptionMouseDown
    object lblCaption: TLabel
      Left = 1
      Top = 1
      Width = 122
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
      Caption = 'Playlist planner'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
      OnMouseDown = lblCaptionMouseDown
      ExplicitLeft = 0
      ExplicitTop = 2
    end
    object btnMinimize: TMPxpButton
      Left = 1193
      Top = 1
      Width = 67
      Height = 35
      Hint = 'Minimize the Playlist Composer window.'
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
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000777777777777777770000000FFFFFFFFFFFFFFFFF0000000FFFFFFFFFFFF
        FFFFF0000000FFFFFFFFFFFFFFFFF00000007777777777777777700000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000}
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
      OnClick = btnMinimizeClick
    end
    object btnMaxNormal: TMPxpButton
      Left = 1126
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
    end
    object btnExit: TMPxpButton
      Left = 1260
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
  object tmrRefresh: TTimer
    Enabled = False
    Interval = 250
    OnTimer = TimerTick
    Left = 1108
    Top = 358
  end
  object FileBrowser: TMfLWFileBrowser
    Title = 'Select introduction bumper'
    Left = 1024
    Top = 358
  end
end
