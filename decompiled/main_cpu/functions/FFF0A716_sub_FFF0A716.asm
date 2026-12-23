; ============================================================================
; Function: sub_FFF0A716
; Address:  0xFFF0A716 - 0xFFF0A730 (size=26 bytes, chunks=1)
; ============================================================================

sub_FFF0A716:
  ; XREF IN: 0xFFF7DAAC(Data_Offset)
  FFF0A716  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A71C  6611              mov.l   #1, r1
  FFF0A71E  F457              btst    #7, [r5].b
  FFF0A720  210F              bne.b   loc_FFF0A72F  ; XREF OUT: 0xFFF0A72F:loc_FFF0A72F
  FFF0A722  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A728  5845              movu.b  [r4], r5
  FFF0A72A  6105              cmp     #0, r5
  FFF0A72C  13                beq.s   loc_FFF0A72F  ; XREF OUT: 0xFFF0A72F:loc_FFF0A72F
  FFF0A72D  6601              mov.l   #0, r1
loc_FFF0A72F:
  ; XREF IN: 0xFFF0A720(Code_Near_Jump), 0xFFF0A72C(Code_Near_Jump)
  FFF0A72F  02                rts
