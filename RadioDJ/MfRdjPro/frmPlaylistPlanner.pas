// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: frmPlaylistPlanner.pas
// Kind: Pascal Unit
// Release date: 15-12-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Modeless playlist planner dialog.
//
// Company: FactoryX
// Intiator(s): Tony (maXcomX), Carmen (carmenh).
// Contributor(s): Tony Kalf (maXcomX), Carmen (carmenh).
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: Requires Windows 10 or higher.
//          Please, read documentation carefully!
//
// Related objects: -
// Related projects: MfPackX410
// Known Issues: -
//
// Compiler version: 23 up to 35
// SDK version: 10.0.28000.2705
//
// Todo: -
//
// =============================================================================
// Source: FactoryX.Code.
// =============================================================================
//
// LICENSE
//
// The contents of this file are subject to the Mozilla Public License
// Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// https://www.mozilla.org/en-US/MPL/2.0/
//
// Software distributed under the License is distributed on an "AS IS"
// basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
// License for the specific language governing rights and limitations
// under the License.
//
// Non commercial users may distribute this sourcecode provided that this
// header is included in full at the top of the file.
// Commercial users are not allowed to distribute this sourcecode as part of
// their product.
//
//==============================================================================
unit frmPlaylistPlanner;

interface

uses
  {WinApi}
  WinApi.Windows,
  WinApi.Messages,
  {System}
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  System.UITypes,
  {Vcl}
  Vcl.Controls,
  Vcl.Graphics,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Grids,
  Vcl.Dialogs,
  {MfComponents}
  MPxpButton,
  MfLWFileBrowser,
  {Application}
  RDJ_Common,
  RDJ.PlaylistDb,
  RDJ.PlaylistManager,
  RDJ.PlaylistTypes,
  RDJ.PlaylistPlanner,
  RDJ.PlaylistPlannerDb,
  RDJ.PlaylistPlannerPlayback;

type

  TfrmPlaylistPlanner = class(TForm)
    PlannerPlans: TComboBox;
    PlannerName: TEdit;
    btnNewPlan: TMPxpButton;
    btnSavePlan: TMPxpButton;
    btnDeletePlan: TMPxpButton;
    btnCheckPlan: TMPxpButton;
    PlannerChannels: TComboBox;
    btnStartNow: TMPxpButton;
    btnArmSchedule: TMPxpButton;
    btnStopPlan: TMPxpButton;
    btnSkipEntry: TMPxpButton;
    btnRefreshPlaylists: TMPxpButton;
    lblRepeatDays: TLabel;
    lblRecurrenceHint: TLabel;
    pnlPlannerToolbar: TPanel;
    PlannerPlaylist: TComboBox;
    lblStartTime: TLabel;
    edtStartTime: TEdit;
    lblEndTime: TLabel;
    edtEndTime: TEdit;
    cbEndPolicy: TComboBox;
    lblFadeSeconds: TLabel;
    edtFadeSeconds: TEdit;
    lblShowTitle: TLabel;
    edtShowTitle: TEdit;
    lblDjTitle: TLabel;
    edtDjTitle: TEdit;
    lblBumperFile: TLabel;
    edtBumperFile: TEdit;
    btnBrowseBumper: TMPxpButton;
    lblArtworkFile: TLabel;
    edtArtworkFile: TEdit;
    btnBrowseArtwork: TMPxpButton;
    btnAddEntry: TMPxpButton;
    btnApplyEntry: TMPxpButton;
    btnRemoveEntry: TMPxpButton;
    btnMoveUp: TMPxpButton;
    btnMoveDown: TMPxpButton;
    pnlEntryDetails: TPanel;
    lblEntryKind: TLabel;
    cbEntryKind: TComboBox;
    mmoHistory: TMemo;
    lblStatus: TLabel;
    PlannerGrid: TStringGrid;
    pnlPlannerClient: TPanel;
    tmrRefresh: TTimer;
    FileBrowser: TMfLWFileBrowser;
    Bevel1: TBevel;
    Bevel2: TBevel;
    PlannerMon: TMPxpButton;
    PlannerTue: TMPxpButton;
    PlannerWed: TMPxpButton;
    PlannerThu: TMPxpButton;
    PlannerFri: TMPxpButton;
    PlannerSat: TMPxpButton;
    PlannerSun: TMPxpButton;
    Bevel3: TBevel;
    chkEnabled: TMPxpButton;
    chkRepeatToFill: TMPxpButton;
    pnlCaption: TPanel;
    lblCaption: TLabel;
    btnMinimize: TMPxpButton;
    btnMaxNormal: TMPxpButton;
    btnExit: TMPxpButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject;
                         var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormKeyDown(Sender: TObject;
                           var Key: Word;
                           Shift: TShiftState);
    procedure EntryKindChanged(Sender: TObject);
    procedure Changed(Sender: TObject);
    procedure SelectPlan(Sender: TObject);
    procedure NewPlan(Sender: TObject);
    procedure SavePlan(Sender: TObject);
    procedure DeletePlan(Sender: TObject);
    procedure CheckPlan(Sender: TObject);
    procedure AddEntry(Sender: TObject);
    procedure UpdateEntry(Sender: TObject);
    procedure RemoveEntry(Sender: TObject);
    procedure MoveUp(Sender: TObject);
    procedure MoveDown(Sender: TObject);
    procedure BrowseBumper(Sender: TObject);
    procedure BrowseArtwork(Sender: TObject);
    procedure StartNow(Sender: TObject);
    procedure ArmSchedule(Sender: TObject);
    procedure StopPlan(Sender: TObject);
    procedure SkipEntry(Sender: TObject);
    procedure RefreshPlaylists(Sender: TObject);
    procedure TimerTick(Sender: TObject);
    procedure GridSelect(Sender: TObject;
                          ACol, ARow: Integer;
                          var CanSelect: Boolean);
    procedure btnExitClick(Sender: TObject);
    procedure btnMinimizeClick(Sender: TObject);
    procedure btnMaxNormalClick(Sender: TObject);
    procedure pnlCaptionMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure lblCaptionMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

  private

    FStore: TRDJPlannerDb;
    FManager: TRDJPlaylistManager;
    FPlayback: TRDJPlannerPlayback;
    FPlan: TRDJPlan;
    FWeekDays: array[TRDJPlanWeekDay] of TMPxpButton;
    FLoading: Boolean;
    FDetailsDirty: Boolean;
    FPlanDirty: Boolean;
    FLastHistory: string;
    FStatusMessage: string;
    FStatusMessages: TStringList;
    FOnVisibilityChanged: TNotifyEvent;

    procedure SetStatusMessage(const AMessage: string);

    procedure ReportError(const AAction: string;
                          E: Exception);

    procedure RefreshStatus();
    function ConfirmAction(const AMessage: string): Boolean;
    procedure LoadPlaylists();
    procedure UpdateEntryControls();
    procedure RefreshPlans();
    procedure RefreshGrid();
    procedure LoadDetails(const AIndex: Integer);

    function TryReadDetails(out AItem: TRDJPlanItem;
                            const AAction: string): Boolean;

    function TryApplyDetails(const AAction: string): Boolean;
    function TrySaveCurrent(): Boolean;
    procedure ReadRepeatDays();
    function CanDiscard(): Boolean;
    function TryMoveEntry(const ADelta: Integer): Boolean;

    procedure BrowseFile(AEdit: TEdit;
                         const AGraphics: Boolean);

    procedure StartPlan(const AScheduled: Boolean);

  protected

    procedure Notification(AComponent: TComponent;
                           Operation: TOperation); override;

  public

    procedure Initialize(ADb: TRDJPlaylistDb;
                         AManager: TRDJPlaylistManager;
                         APlayback: TRDJPlannerPlayback;
                         const AChannelCount: Integer);

    property OnVisibilityChanged: TNotifyEvent read FOnVisibilityChanged write FOnVisibilityChanged;
  end;


implementation

uses

  RDJ.Log;

{$R *.dfm}


procedure TfrmPlaylistPlanner.SetStatusMessage(const AMessage: string);
begin

  FStatusMessage := AMessage;
  if AMessage <> '' then
    begin

      FStatusMessages.Add(FormatDateTime('hh:nn:ss', Now) + ' ' + AMessage);
      while FStatusMessages.Count > 100 do
        FStatusMessages.Delete(0);
    end;
  RefreshStatus;
end;


procedure TfrmPlaylistPlanner.ReportError(const AAction: string;
                                          E: Exception);
begin

  SetStatusMessage('Error - ' + AAction + ': ' + E.Message);
  RDJLog('Planner', AAction + ': ' + E.ClassName + ': ' + E.Message);
end;


procedure TfrmPlaylistPlanner.RefreshStatus();
var
  History, PlaybackStatus: string;

begin

  PlaybackStatus := '';
  History := '';
  if Assigned(FPlayback) then
    begin
      PlaybackStatus := FPlayback.Status;
      History := FPlayback.Planner.History.Text;
    end;

  if (FStatusMessage <> '') then
    begin
      lblStatus.Caption := StringReplace(FStatusMessage, sLineBreak, '; ', [rfReplaceAll]);

      if (PlaybackStatus <> '') then
        lblStatus.Caption := lblStatus.Caption + ' | ' + PlaybackStatus;
    end
  else
    lblStatus.Caption := PlaybackStatus;

  lblStatus.Hint := FStatusMessage;

  if (FStatusMessages.Count > 0) then
    History := History + sLineBreak + 'Planner messages:' + sLineBreak + FStatusMessages.Text;

  if (History <> FLastHistory) then
    begin
      mmoHistory.Lines.Text := History;
      FLastHistory := History;
    end;
end;


function TfrmPlaylistPlanner.ConfirmAction(const AMessage: string): Boolean;
var
  Dialog: TForm;

begin

  Dialog := CreateMessageDialog(AMessage,
                               mtConfirmation,
                               [mbYes, mbNo]);
  try

    Dialog.PopupMode := pmExplicit;
    Dialog.PopupParent := Self;
    Dialog.Position := poOwnerFormCenter;
    Result := Dialog.ShowModal = mrYes;
  finally

    Dialog.Free;
  end;
end;


procedure TfrmPlaylistPlanner.FormCreate(Sender: TObject);
begin

  // No form caption
  SetWindowLong(Handle,
                GWL_STYLE,
                GetWindowLong(Handle, GWL_STYLE) and not WS_CAPTION or WS_BORDER);

  FStatusMessages := TStringList.Create;
  FLoading := True;
  FPlan := TRDJPlan.Create;
  FPlan.Name := PlannerName.Text;
  FWeekDays[pwdMonday] := PlannerMon;
  FWeekDays[pwdTuesday] := PlannerTue;
  FWeekDays[pwdWednesday] := PlannerWed;
  FWeekDays[pwdThursday] := PlannerThu;
  FWeekDays[pwdFriday] := PlannerFri;
  FWeekDays[pwdSaturday] := PlannerSat;
  FWeekDays[pwdSunday] := PlannerSun;
  FLoading := False;
end;


procedure TfrmPlaylistPlanner.FormDestroy(Sender: TObject);
begin

  if Assigned(tmrRefresh) then
    tmrRefresh.Enabled := False;
  if Assigned(FPlayback) then
    FPlayback.RemoveFreeNotification(Self);
  FreeAndNil(FPlan);
  FreeAndNil(FStore);
  FreeAndNil(FStatusMessages);
end;


procedure TfrmPlaylistPlanner.Notification(AComponent: TComponent;
                                           Operation: TOperation);
begin

  inherited Notification(AComponent, Operation);

  if (Operation = opRemove) and (AComponent = FPlayback) then
    begin
      FPlayback := nil;

      if Assigned(tmrRefresh) then
        tmrRefresh.Enabled := False;
    end;
end;


procedure TfrmPlaylistPlanner.pnlCaptionMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
const
  SC_DRAGMOVE = $F012;

begin

  if (Button = mbLeft) then
    begin

      ReleaseCapture();
      Perform(WM_SYSCOMMAND,
              SC_DRAGMOVE,
              0);
    end;

end;


procedure TfrmPlaylistPlanner.Initialize(ADb: TRDJPlaylistDb;
                                         AManager: TRDJPlaylistManager;
                                         APlayback: TRDJPlannerPlayback;
                                         const AChannelCount: Integer);
var
  I: Integer;

begin

  if Assigned(FStore) then
    Exit;

  try

    FLoading := True;
    try

      if not Assigned(ADb) or not Assigned(AManager) or not Assigned(APlayback) then
        begin
          pnlPlannerToolbar.Enabled := False;
          pnlEntryDetails.Enabled := False;
          SetStatusMessage('Error - Initialize planner: Planner services are not available. Initialize RDJ Pro first.');
          Exit;
        end;

      FStore := TRDJPlannerDb.Create(ADb);
      FManager := AManager;
      FPlayback := APlayback;
      FPlayback.FreeNotification(Self);

      for I := 0 to AChannelCount - 1 do
        PlannerChannels.Items.Add('Channel ' + IntToStr(I + 1));

      if (PlannerChannels.Items.Count > 0) then
        PlannerChannels.ItemIndex := 0;

      LoadPlaylists;
      RefreshPlans;
      RefreshGrid;
      LoadDetails(-1);

    finally
      FLoading := False;
    end;

    tmrRefresh.Enabled := True;

  except

    on E: Exception do
      begin

        tmrRefresh.Enabled := False;
        pnlPlannerToolbar.Enabled := False;
        pnlEntryDetails.Enabled := False;
        ReportError('Initialize planner', E);
      end;
  end;
end;


procedure TfrmPlaylistPlanner.lblCaptionMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
const
  SC_DRAGMOVE = $F012;

begin

  if (Button = mbLeft) then
    begin

      ReleaseCapture();
      Perform(WM_SYSCOMMAND,
              SC_DRAGMOVE,
              0);
    end;
end;


procedure TfrmPlaylistPlanner.Changed(Sender: TObject);
var
  Day: TRDJPlanWeekDay;

begin

  if FLoading or (csLoading in ComponentState) then
    Exit;

  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if (Sender = FWeekDays[Day]) then
      begin
        FPlanDirty := True;
        Exit;
      end;

  if (Sender = PlannerName) or (Sender = PlannerChannels) then
    FPlanDirty := True
  else
    FDetailsDirty := True;
end;


procedure TfrmPlaylistPlanner.RefreshPlans();
var
  Plans: TList<TRDJPlanInfo>;
  I: Integer;

begin

  Plans := FStore.GetPlans();

  try
    PlannerPlans.Items.Clear;

    for I := 0 to Plans.Count - 1 do
      PlannerPlans.Items.AddObject(Plans[I].Name,
                                   TObject(NativeInt(Plans[I].PlanID)));

    PlannerPlans.ItemIndex := PlannerPlans.Items.IndexOfObject(TObject(NativeInt(FPlan.PlanID)));

  finally
    Plans.Free;
  end;
end;


procedure TfrmPlaylistPlanner.LoadPlaylists();
var
  Playlists: TList<TRDJPlaylistInfo>;
  I: Integer;

begin

  Playlists := FManager.GetAllPlaylists();

  try
    PlannerPlaylist.Items.Clear;

    for I := 0 to Playlists.Count - 1 do
      PlannerPlaylist.Items.AddObject(Playlists[I].Name,
                                      TObject(NativeInt(Playlists[I].PlaylistID)));

    if (PlannerPlaylist.Items.Count > 0) then
      PlannerPlaylist.ItemIndex := 0;

  finally
    Playlists.Free;
  end;
end;


procedure TfrmPlaylistPlanner.RefreshPlaylists(Sender: TObject);
begin

  try
    LoadPlaylists();
    SetStatusMessage('Playlist list refreshed. Select the playlist you want to use.');

  except
    on E: Exception do
      ReportError('Refresh playlists', E);
  end;
end;


procedure TfrmPlaylistPlanner.RefreshGrid;
var
  I: Integer;
  Selected: Integer;
  Item: TRDJPlanItem;

begin

  FLoading := True;

  try
    Selected := PlannerGrid.Row;

    if (FPlan.Items.Count = 0) then
      PlannerGrid.RowCount := 2;

    if (FPlan.Items.Count > 0) then
      PlannerGrid.RowCount := FPlan.Items.Count + 1;

    PlannerGrid.Rows[0].CommaText := 'Order,Enabled,Playlist,Start,End,Transition,Bumper,Show,DJ,Artwork';

    if (FPlan.Items.Count = 0) then
      PlannerGrid.Rows[1].Clear;

    for I := 0 to FPlan.Items.Count - 1 do
      begin
        Item := FPlan.Items[I];
        PlannerGrid.Cells[0, I + 1] := IntToStr(I + 1);

        if Item.Enabled then
          PlannerGrid.Cells[1, I + 1] := 'Yes'
        else
          PlannerGrid.Cells[1, I + 1] := 'No';

        PlannerGrid.Cells[2, I + 1] := Item.PlaylistName;

        if (Item.PlaylistName = '') then
          PlannerGrid.Cells[2, I + 1] := 'Missing playlist #' + IntToStr(Item.PlaylistID);

        PlannerGrid.Cells[3, I + 1] := RDJPlanTimeText(Item.StartMinute);
        PlannerGrid.Cells[4, I + 1] := RDJPlanTimeText(Item.EndMinute);

        if (Item.EndPolicy = pepFinishTrack) then
          PlannerGrid.Cells[5, I + 1] := 'Finish current track'
        else
          PlannerGrid.Cells[5, I + 1] := 'Fade at end';

        if (Item.Kind = pikLiveShow) then
          begin
            PlannerGrid.Cells[2, I + 1] := 'LIVE: ' + Item.ShowTitle;
            PlannerGrid.Cells[5, I + 1] := 'Automatic takeover';
          end;

        PlannerGrid.Cells[6, I + 1] := Item.BumperFile;
        PlannerGrid.Cells[7, I + 1] := Item.ShowTitle;
        PlannerGrid.Cells[8, I + 1] := Item.DjTitle;
        PlannerGrid.Cells[9, I + 1] := Item.ArtworkFile;
      end;

    if (Selected >= PlannerGrid.RowCount) then
      Selected := PlannerGrid.RowCount - 1;

    if (Selected < 1) then
      Selected := 1;

    PlannerGrid.Row := Selected;

  finally
    FLoading := False;
  end;
end;


procedure TfrmPlaylistPlanner.LoadDetails(const AIndex: Integer);
var
  Item: TRDJPlanItem;

begin

  FLoading := True;

  try
    Item := RDJEmptyPlanItem();

    if (AIndex >= 0) and (AIndex < FPlan.Items.Count) then
      Item := FPlan.Items[AIndex];

    PlannerPlaylist.ItemIndex := PlannerPlaylist.Items.IndexOfObject(TObject(NativeInt(Item.PlaylistID)));

    if (Item.PlaylistID = 0) and (PlannerPlaylist.Items.Count > 0) then
      PlannerPlaylist.ItemIndex := 0;

    cbEntryKind.ItemIndex := Ord(Item.Kind);
    UpdateEntryControls();

    edtStartTime.Text := RDJPlanTimeText(Item.StartMinute);
    edtEndTime.Text := RDJPlanTimeText(Item.EndMinute);
    cbEndPolicy.ItemIndex := Ord(Item.EndPolicy);
    edtFadeSeconds.Text := IntToStr(Item.FadeSeconds);
    chkEnabled.Checked := Item.Enabled;
    chkRepeatToFill.Checked := Item.RepeatToFill;
    edtBumperFile.Text := Item.BumperFile;
    edtShowTitle.Text := Item.ShowTitle;
    edtDjTitle.Text := Item.DjTitle;
    edtArtworkFile.Text := Item.ArtworkFile;

  finally
    FLoading := False;
    FDetailsDirty := False;
  end;
end;


function TfrmPlaylistPlanner.TryReadDetails(out AItem: TRDJPlanItem;
                                            const AAction: string): Boolean;
var
  Issue: string;

begin

  Result := False;
  AItem := RDJEmptyPlanItem();
  Issue := '';

  if (cbEntryKind.ItemIndex < 0) or (cbEntryKind.ItemIndex > Ord(High(TRDJPlanItemKind))) then
    Issue := 'Select an entry type.'
  else
    begin
      AItem.Kind := TRDJPlanItemKind(cbEntryKind.ItemIndex);

      if (AItem.Kind = pikPlaylist) and (PlannerPlaylist.ItemIndex < 0) then
        Issue := 'Select a playlist for this entry.'
      else
        if not RDJTryParsePlanTime(edtStartTime.Text, AItem.StartMinute, Issue) then
          Issue := 'Start: ' + Issue
        else
          if not RDJTryParsePlanTime(edtEndTime.Text, AItem.EndMinute, Issue) then
            Issue := 'End: ' + Issue
          else
            if AItem.Kind = pikPlaylist then
              begin

                if not TryStrToInt(edtFadeSeconds.Text, AItem.FadeSeconds) or
                   (AItem.FadeSeconds < 1) or (AItem.FadeSeconds > 60) then
                  Issue := 'Enter a fade duration from 1 to 60 seconds.'
                else
                  if (cbEndPolicy.ItemIndex < Ord(Low(TRDJPlanEndPolicy))) or
                     (cbEndPolicy.ItemIndex > Ord(High(TRDJPlanEndPolicy))) then
                    Issue := 'Select how this entry should end.';
              end;
    end;

  if (Issue = '') and (AItem.Kind = pikLiveShow) and ((AItem.StartMinute < 0) or (AItem.EndMinute < 0)) then
    Issue := 'A live show needs both start and end times.';

  if (Issue <> '') then
    begin
      SetStatusMessage('Error - ' + AAction + ': ' + Issue);
      Exit;
    end;

  if (AItem.Kind = pikPlaylist) then
    begin
      AItem.PlaylistID := NativeInt(PlannerPlaylist.Items.Objects[PlannerPlaylist.ItemIndex]);
      AItem.PlaylistName := PlannerPlaylist.Text;
      AItem.EndPolicy := TRDJPlanEndPolicy(cbEndPolicy.ItemIndex);
      AItem.RepeatToFill := chkRepeatToFill.Checked;
      AItem.BumperFile := Trim(edtBumperFile.Text);
    end
  else
    begin
      AItem.PlaylistName := 'Live show';
      AItem.EndPolicy := pepFadeAtEnd;
      AItem.RepeatToFill := False;
    end;

  AItem.Enabled := chkEnabled.Checked;
  AItem.ShowTitle := Trim(edtShowTitle.Text);
  AItem.DjTitle := Trim(edtDjTitle.Text);
  AItem.ArtworkFile := Trim(edtArtworkFile.Text);
  Result := True;
end;


procedure TfrmPlaylistPlanner.UpdateEntryControls();
var
  PlaylistEntry: Boolean;

begin

  PlaylistEntry := cbEntryKind.ItemIndex = Ord(pikPlaylist);
  PlannerPlaylist.Enabled := PlaylistEntry;
  cbEndPolicy.Enabled := PlaylistEntry;
  edtFadeSeconds.Enabled := PlaylistEntry;
  chkRepeatToFill.Enabled := PlaylistEntry;
  edtBumperFile.Enabled := PlaylistEntry;
  btnBrowseBumper.Enabled := PlaylistEntry;
end;


procedure TfrmPlaylistPlanner.EntryKindChanged(Sender: TObject);
begin

  UpdateEntryControls();
  Changed(Sender);
end;



function TfrmPlaylistPlanner.TryApplyDetails(const AAction: string): Boolean;
var
  Item: TRDJPlanItem;

begin

  Result := True;

  if FDetailsDirty and (FPlan.Items.Count > 0) then
    begin
      Result := TryReadDetails(Item, AAction);

      if not Result then
        Exit;

      FPlan.Items[PlannerGrid.Row - 1] := Item;
      FPlanDirty := True;
      FDetailsDirty := False;
    end;
end;


function TfrmPlaylistPlanner.CanDiscard(): Boolean;
begin

  Result := not (FPlanDirty or FDetailsDirty);

  if not Result then
    Result := ConfirmAction('Discard unsaved plan changes?');
end;


procedure TfrmPlaylistPlanner.SelectPlan(Sender: TObject);
var
  Loaded: TRDJPlan;
  ID: Integer;
  Day: TRDJPlanWeekDay;

begin

  try
    if (PlannerPlans.ItemIndex < 0) then
      Exit;

    if not CanDiscard() then
      begin
        RefreshPlans();
        Exit;
      end;

    ID := NativeInt(PlannerPlans.Items.Objects[PlannerPlans.ItemIndex]);
    Loaded := FStore.LoadPlan(ID);
    FreeAndNil(FPlan);
    FPlan := Loaded;
    FLoading := True;

    try
      PlannerName.Text := FPlan.Name;
      PlannerChannels.ItemIndex := FPlan.ChannelIndex;

      for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
        FWeekDays[Day].Checked := Day in FPlan.RepeatWeekDays;

    finally
      FLoading := False;
    end;

    FPlanDirty := False;
    FDetailsDirty := False;
    RefreshGrid;
    LoadDetails(PlannerGrid.Row - 1);
    SetStatusMessage('Plan loaded.');

  except
    on E: Exception do
      ReportError('Open plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.NewPlan(Sender: TObject);
var
  Day: TRDJPlanWeekDay;

begin

  try
    if not CanDiscard() then
      Exit;

    FreeAndNil(FPlan);
    FPlan := TRDJPlan.Create;
    FPlan.Name := 'New plan';
    FLoading := True;

    try
      PlannerName.Text := FPlan.Name;
      PlannerPlans.ItemIndex := -1;

      for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
        FWeekDays[Day].Checked := False;

    finally
      FLoading := False;
    end;

    FPlanDirty := False;
    FDetailsDirty := False;
    RefreshGrid;
    LoadDetails(-1);
    SetStatusMessage('New plan. Add entries and save before leaving the editor.');

  except
    on E: Exception do
      ReportError('New plan', E);
  end;
end;


function TfrmPlaylistPlanner.TrySaveCurrent(): Boolean;
var
  Issue: string;

begin

  Result := False;

  if not TryApplyDetails('Save plan') then
    Exit;

  FPlan.Name := Trim(PlannerName.Text);
  FPlan.ChannelIndex := PlannerChannels.ItemIndex;
  ReadRepeatDays();
  Issue := FPlan.ValidationError();

  if (Issue <> '') then
    begin

      SetStatusMessage('Error - Save plan: ' + Issue);
      Exit;
    end;

  FStore.SavePlan(FPlan);
  FPlanDirty := False;
  FDetailsDirty := False;
  RefreshPlans();
  RefreshGrid();
  Result := True;
end;


procedure TfrmPlaylistPlanner.ReadRepeatDays();
var
  Day: TRDJPlanWeekDay;

begin

  FPlan.RepeatWeekDays := [];

  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if FWeekDays[Day].Checked then
      Include(FPlan.RepeatWeekDays,
              Day);
end;


procedure TfrmPlaylistPlanner.SavePlan(Sender: TObject);
begin

  try
    if not TrySaveCurrent() then
      Exit;

    SetStatusMessage('Plan saved. Changes apply when the plan is started again.');

  except
    on E: Exception do
      ReportError('Save plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.DeletePlan(Sender: TObject);
begin

  try
    if FPlan.PlanID = 0 then
      Exit;

    if not ConfirmAction('Delete this saved plan? Playlists and media files are preserved.') then
      Exit;

    FStore.DeletePlan(FPlan.PlanID);
    FPlanDirty := False;
    FDetailsDirty := False;
    NewPlan(nil);
    RefreshPlans();

  except
    on E: Exception do
      ReportError('Delete plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.CheckPlan(Sender: TObject);
var
  Issues: string;

begin

  try
    if not TryApplyDetails('Check plan') then
      Exit;

    FPlan.Name := Trim(PlannerName.Text);
    FPlan.ChannelIndex := PlannerChannels.ItemIndex;
    ReadRepeatDays();
    Issues := FStore.CheckPlan(FPlan);

    if (Issues <> '') then
      SetStatusMessage('Error - Check plan: ' + Issues)
    else
      SetStatusMessage('Check plan: Plan references are available. Playback still depends on supported audio and file availability when the plan runs.');

  except
    on E: Exception do
      ReportError('Check plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.AddEntry(Sender: TObject);
var
  Item: TRDJPlanItem;

begin

  try

    if not TryReadDetails(Item,
                          'Add entry') then
      Exit;

    FPlan.Items.Add(Item);
    FPlanDirty := True;
    FDetailsDirty := False;
    RefreshGrid();
    PlannerGrid.Row := FPlan.Items.Count;
    LoadDetails(PlannerGrid.Row - 1);
    SetStatusMessage('Entry added. Save to store the plan.');

  except
    on E: Exception do
      ReportError('Add entry', E);
  end;
end;


procedure TfrmPlaylistPlanner.UpdateEntry(Sender: TObject);
begin

  try
    if not TryApplyDetails('Apply entry') then
      Exit;

    RefreshGrid();
    SetStatusMessage('Entry applied. Save to store the plan.');

  except
    on E: Exception do
      ReportError('Apply entry', E);
  end;
end;


procedure TfrmPlaylistPlanner.RemoveEntry(Sender: TObject);
begin

  try
    if (FPlan.Items.Count = 0) then
      Exit;

    FPlan.Items.Delete(PlannerGrid.Row - 1);
    FPlanDirty := True;
    FDetailsDirty := False;
    RefreshGrid();
    LoadDetails(PlannerGrid.Row - 1);
    SetStatusMessage('Entry removed. Save to store the plan.');

  except
    on E: Exception do
      ReportError('Remove entry', E);
  end;
end;


function TfrmPlaylistPlanner.TryMoveEntry(const ADelta: Integer): Boolean;
var
  Index: Integer;

begin

  Result := False;
  Index := PlannerGrid.Row - 1;

  if (Index < 0) or (Index >= FPlan.Items.Count) or (Index + ADelta < 0) or (Index + ADelta >= FPlan.Items.Count) then
    Exit;

  if not TryApplyDetails('Move entry') then
    Exit;

  FPlan.Items.Exchange(Index, Index + ADelta);
  FPlanDirty := True;
  RefreshGrid();
  PlannerGrid.Row := Index + ADelta + 1;
  LoadDetails(PlannerGrid.Row - 1);
  Result := True;
end;


procedure TfrmPlaylistPlanner.MoveUp(Sender: TObject);
begin

  try
    if not TryMoveEntry(-1) then
      Exit;

    SetStatusMessage('Entry moved. Save to store the plan.');

  except
    on E: Exception do
      ReportError('Move entry up', E);
  end;
end;


procedure TfrmPlaylistPlanner.MoveDown(Sender: TObject);
begin

  try
    if not TryMoveEntry(1) then
      Exit;

    SetStatusMessage('Entry moved. Save to store the plan.');

  except
    on E: Exception do
      ReportError('Move entry down', E);
  end;
end;


procedure TfrmPlaylistPlanner.BrowseFile(AEdit: TEdit;
                                         const AGraphics: Boolean);
begin

  FileBrowser.FileFilter := fbxAudio;
  FileBrowser.Title := 'Select introduction bumper';

  if AGraphics then
    begin
      FileBrowser.FileFilter := fbxGraphics;
      FileBrowser.Title := 'Select show artwork';
    end;

  FileBrowser.InitialDirectory := ExtractFilePath(AEdit.Text);

  if FileBrowser.Execute then
    AEdit.Text := FileBrowser.FileURI;
end;


procedure TfrmPlaylistPlanner.BrowseBumper(Sender: TObject);
begin

  try
    BrowseFile(edtBumperFile, False);

  except
    on E: Exception do
      ReportError('Select bumper', E);
  end;
end;


procedure TfrmPlaylistPlanner.BrowseArtwork(Sender: TObject);
begin

  try
    BrowseFile(edtArtworkFile, True);

  except
    on E: Exception do
      ReportError('Select artwork', E);
  end;
end;


procedure TfrmPlaylistPlanner.StartPlan(const AScheduled: Boolean);
var
  Issues: string;
  UseClock: Boolean;

begin

  try
    Issues := '';

    if not Assigned(FPlayback) then
      Issues := 'Planner playback is not available.'
    else
      if FPlayback.Planner.Active then
        Issues := 'Stop the running plan before starting another plan.';

    if (Issues <> '') then
      begin
        SetStatusMessage('Error - Start plan: ' + Issues);
        Exit;
      end;

    if not TrySaveCurrent() then
      Exit;

    UseClock := AScheduled or FPlan.HasTimeSlots();
    Issues := FPlan.ValidationError(UseClock);

    if (Issues = '') then
      Issues := FStore.CheckPlan(FPlan);

    if (Issues <> '') then
      begin
        SetStatusMessage('Error - Start plan: ' + Issues);
        Exit;
      end;

    if not FPlayback.TryStartPlan(FPlan, UseClock, Issues, True, not AScheduled) then
      begin
        SetStatusMessage('Error - Start plan: ' + Issues);
        Exit;
      end;

    SetStatusMessage('');

  except
    on E: Exception do
      ReportError('Start plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.StartNow(Sender: TObject);
begin

  StartPlan(False);
end;


procedure TfrmPlaylistPlanner.ArmSchedule(Sender: TObject);
begin

  StartPlan(True);
end;


procedure TfrmPlaylistPlanner.StopPlan(Sender: TObject);
begin

  try
    if Assigned(FPlayback) then
      FPlayback.StopPlan;

    SetStatusMessage('');

  except
    on E: Exception do
      ReportError('Stop plan', E);
  end;
end;


procedure TfrmPlaylistPlanner.SkipEntry(Sender: TObject);
begin

  try
    if Assigned(FPlayback) then
      FPlayback.SkipCurrent;

    SetStatusMessage('');

  except
    on E: Exception do
      ReportError('Skip entry', E);
  end;
end;


procedure TfrmPlaylistPlanner.TimerTick(Sender: TObject);

begin

  try
    RefreshStatus();

  except
    on E: Exception do
      begin
        // A failed display refresh must not keep raising on every timer tick.
        tmrRefresh.Enabled := False;
        ReportError('Refresh planner status', E);
      end;
  end;
end;


procedure TfrmPlaylistPlanner.GridSelect(Sender: TObject;
                                      ACol, ARow: Integer;
                                      var CanSelect: Boolean);
begin

  if FLoading or (ARow = PlannerGrid.Row) then
    Exit;

  try
    if not TryApplyDetails('Select entry') then
      begin
        CanSelect := False;
        Exit;
      end;

    LoadDetails(ARow - 1);

  except
    on E: Exception do
      begin
        CanSelect := False;
        ReportError('Select entry', E);
      end;
  end;
end;


procedure TfrmPlaylistPlanner.btnExitClick(Sender: TObject);
begin

  Close();
end;


procedure TfrmPlaylistPlanner.btnMaxNormalClick(Sender: TObject);
begin

  if (WindowState = wsMaximized) then
    WindowState := wsNormal
  else
    if (WindowState = wsNormal) then
      WindowState := wsMaximized;

  Invalidate;
end;


procedure TfrmPlaylistPlanner.btnMinimizeClick(Sender: TObject);
begin

   WindowState := wsMinimized;
end;


procedure TfrmPlaylistPlanner.FormClose(Sender: TObject;
                                        var Action: TCloseAction);
begin

  // Keep the editable plan available when the toggle opens this window again.
  Action := caHide;
end;


procedure TfrmPlaylistPlanner.FormShow(Sender: TObject);
begin

  ApplyDarkWindowFrame(Handle);

  SetWindowPos(Handle,
               HWND_TOPMOST,
               0,
               0,
               0,
               0,
               SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);

  if Assigned(FOnVisibilityChanged) then
    FOnVisibilityChanged(Self);
end;


procedure TfrmPlaylistPlanner.FormHide(Sender: TObject);
begin

  if Assigned(FOnVisibilityChanged) then
    FOnVisibilityChanged(Self);
end;


procedure TfrmPlaylistPlanner.FormKeyDown(Sender: TObject;
                                          var Key: Word;
                                          Shift: TShiftState);
begin

  if (Key = VK_ESCAPE) then
    begin
      Close();
      Key := 0;
    end;
end;

end.
