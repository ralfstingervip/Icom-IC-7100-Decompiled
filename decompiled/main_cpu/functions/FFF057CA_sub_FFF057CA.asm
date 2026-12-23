; ============================================================================
; Function: sub_FFF057CA
; Address:  0xFFF057CA - 0xFFF05814 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05816 (sub_FFF05814) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF057CA:
  ; XREF IN: 0xFFF05816(Code_Near_Call)
  FFF057CA  7EA6              push.l  r6
  FFF057CC  FB4284020000      mov.l   #byte_284, r4  ; XREF OUT: 0x00000284:byte_284
  FFF057D2  5845              movu.b  [r4], r5
  FFF057D4  6616              mov.l   #1, r6
  FFF057D6  6105              cmp     #0, r5
  FFF057D8  2137              bne.b   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF057DA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF057E0  F457              btst    #7, [r5].b
  FFF057E2  212D              bne.b   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF057E4  F456              btst    #6, [r5].b
  FFF057E6  2129              bne.b   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF057E8  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF057EE  F457              btst    #7, [r5].b
  FFF057F0  211F              bne.b   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF057F2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF057F8  F457              btst    #7, [r5].b
  FFF057FA  2115              bne.b   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF057FC  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF05802  B059              movu.b  1[r5], r1
  FFF05804  64F1              and     #0Fh, r1
  FFF05806  05738C00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0580A  6111              cmp     #1, r1
  FFF0580C  1B                bne.s   loc_FFF0580F  ; XREF OUT: 0xFFF0580F:loc_FFF0580F
  FFF0580D  6606              mov.l   #0, r6
loc_FFF0580F:
  ; XREF IN: 0xFFF057D8(Code_Near_Jump), 0xFFF057E2(Code_Near_Jump), 0xFFF057E6(Code_Near_Jump), 0xFFF057F0(Code_Near_Jump), 0xFFF057FA(Code_Near_Jump), 0xFFF0580C(Code_Near_Jump)
  FFF0580F  EF61              mov.l   r6, r1
  FFF05811  3F6601            rtsd    #4, r6-r6
