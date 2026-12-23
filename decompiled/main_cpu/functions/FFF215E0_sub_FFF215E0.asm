; ============================================================================
; Function: sub_FFF215E0
; Address:  0xFFF215E0 - 0xFFF21631 (size=81 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2149F (sub_FFF2149F) [Code_Near_Call]
;   -> 0xFFF214B1 (sub_FFF214B1) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF214CF (sub_FFF214CF) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF215E0:
  ; XREF IN: 0xFFF7F644(Data_Offset)
  FFF215E0  6E67              pushm   r6-r7
  FFF215E2  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF215E8  B251              movu.b  8[r5], r1
  FFF215EA  6626              mov.l   #2, r6
  FFF215EC  64F1              and     #0Fh, r1
  FFF215EE  058BCEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF215F2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF215F8  EF17              mov.l   r1, r7
  FFF215FA  F457              btst    #7, [r5].b
  FFF215FC  2121              bne.b   loc_FFF2161D  ; XREF OUT: 0xFFF2161D:loc_FFF2161D
  FFF215FE  EF71              mov.l   r7, r1
  FFF21600  399FFE            bsr.w   sub_FFF2149F  ; XREF OUT: 0xFFF2149F:sub_FFF2149F
  FFF21603  6101              cmp     #0, r1
  FFF21605  2018              beq.b   loc_FFF2161D  ; XREF OUT: 0xFFF2161D:loc_FFF2161D
  FFF21607  EF71              mov.l   r7, r1
  FFF21609  39A8FE            bsr.w   sub_FFF214B1  ; XREF OUT: 0xFFF214B1:sub_FFF214B1
  FFF2160C  6614              mov.l   #1, r4
  FFF2160E  6623              mov.l   #2, r3
  FFF21610  6602              mov.l   #0, r2
  FFF21612  054C96FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF21616  EF72              mov.l   r7, r2
  FFF21618  39B7FE            bsr.w   sub_FFF214CF  ; XREF OUT: 0xFFF214CF:sub_FFF214CF
  FFF2161B  6616              mov.l   #1, r6
loc_FFF2161D:
  ; XREF IN: 0xFFF215FC(Code_Near_Jump), 0xFFF21605(Code_Near_Jump)
  FFF2161D  6602              mov.l   #0, r2
  FFF2161F  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF21625  6614              mov.l   #1, r4
  FFF21627  EF23              mov.l   r2, r3
  FFF21629  3927D6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2162C  EF61              mov.l   r6, r1
  FFF2162E  3F6702            rtsd    #8, r6-r7
