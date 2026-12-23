; ============================================================================
; Function: sub_FFF36D10
; Address:  0xFFF36D10 - 0xFFF36D5D (size=77 bytes, chunks=1)
; Callers (22):
;   <- 0xFFF0BC74 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BD78 (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF20A0C (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF210A6 (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210D4 (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF21E26 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF239D4 (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF368BA (sub_FFF368A8) [Code_Near_Call]
;   <- 0xFFF369CA (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36C43 (sub_FFF36C36) [Code_Near_Call]
;   <- 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   <- 0xFFF3AFD2 (sub_FFF3AFD2) [Code_Near_Jump]
;   <- 0xFFF3B04B (sub_FFF3B04B) [Code_Near_Call]
;   <- 0xFFF3B1B3 (sub_FFF3B1A8) [Code_Near_Call]
;   <- 0xFFF3B1C8 (sub_FFF3B1BC) [Code_Near_Call]
;   <- 0xFFF3B1F6 (sub_FFF3B1F6) [Code_Near_Call]
;   <- 0xFFF3B3F6 (sub_FFF3B3EA) [Code_Near_Call]
;   <- 0xFFF41BF2 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41CE1 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42729 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF42885 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF4B848 (sub_FFF380FB) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF06EBE (sub_FFF06EBE) [Code_Near_Call]
;   -> 0xFFF36D5D (sub_FFF36D5D) [Code_Near_Call]
; ============================================================================

sub_FFF36D10:
  ; XREF IN: 0xFFF0BC74(Code_Near_Call), 0xFFF0BD78(Code_Near_Call), 0xFFF20A0C(Code_Near_Call), 0xFFF210A6(Code_Near_Call), 0xFFF210D4(Code_Near_Call), 0xFFF21E26(Code_Near_Call), 0xFFF239D4(Code_Near_Call), 0xFFF368BA(Code_Near_Call), ... (+14)
  FFF36D10  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36D16  F457              btst    #7, [r5].b
  FFF36D18  203B              beq.b   loc_FFF36D53  ; XREF OUT: 0xFFF36D53:loc_FFF36D53
  FFF36D1A  F456              btst    #6, [r5].b
  FFF36D1C  2012              beq.b   loc_FFF36D2E  ; XREF OUT: 0xFFF36D2E:loc_FFF36D2E
  FFF36D1E  05CF01FD          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF36D22  05F901FD          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
  FFF36D26  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36D2C  F05E              bclr    #6, [r5].b
loc_FFF36D2E:
  ; XREF IN: 0xFFF36D1C(Code_Near_Jump)
  FFF36D2E  F05F              bclr    #7, [r5].b
  FFF36D30  6611              mov.l   #1, r1
  FFF36D32  058C01FD          bsr.a   sub_FFF06EBE  ; XREF OUT: 0xFFF06EBE:sub_FFF06EBE
  FFF36D36  392700            bsr.w   sub_FFF36D5D  ; XREF OUT: 0xFFF36D5D:sub_FFF36D5D
  FFF36D39  6601              mov.l   #0, r1
  FFF36D3B  058301FD          bsr.a   sub_FFF06EBE  ; XREF OUT: 0xFFF06EBE:sub_FFF06EBE
  FFF36D3F  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF36D45  F457              btst    #7, [r5].b
  FFF36D47  200C              beq.b   loc_FFF36D53  ; XREF OUT: 0xFFF36D53:loc_FFF36D53
  FFF36D49  F05F              bclr    #7, [r5].b
  FFF36D4B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF36D51  F056              bset    #6, [r5].b
loc_FFF36D53:
  ; XREF IN: 0xFFF36D18(Code_Near_Jump), 0xFFF36D47(Code_Near_Jump)
  FFF36D53  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36D59  3C5200            mov.b   #0, 2[r5]
  FFF36D5C  02                rts
