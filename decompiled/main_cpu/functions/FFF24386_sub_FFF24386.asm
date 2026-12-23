; ============================================================================
; Function: sub_FFF24386
; Address:  0xFFF24386 - 0xFFF243AA (size=36 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF0BDA6 (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF0BDED (sub_FFF0BDC3) [Code_Near_Jump]
;   <- 0xFFF0F437 (sub_FFF0F3EF) [Code_Near_Call]
;   <- 0xFFF0F581 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF107F0 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1792E (sub_FFF17882) [Code_Near_Jump]
;   <- 0xFFF1E14A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E255 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF24534 (sub_FFF244AA) [Code_Near_Call]
;   <- 0xFFF3CD0D (sub_FFF3CD0D) [Code_Near_Jump]
;   <- 0xFFF432DA (sub_FFF43283) [Code_Near_Call]
;   <- 0xFFF43315 (sub_FFF43283) [Code_Near_Call]
;   <- 0xFFF43387 (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF433DE (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF43403 (sub_FFF43325) [Code_Near_Call]
; ============================================================================

sub_FFF24386:
  ; XREF IN: 0xFFF0BDA6(Code_Near_Call), 0xFFF0BDED(Code_Near_Jump), 0xFFF0F437(Code_Near_Call), 0xFFF0F581(Code_Near_Call), 0xFFF107F0(Code_Near_Call), 0xFFF1792E(Code_Near_Jump), 0xFFF1E14A(Code_Near_Call), 0xFFF1E255(Code_Near_Call), ... (+7)
  FFF24386  FB5202AB0000      mov.l   #byte_AB02, r5  ; XREF OUT: 0x0000AB02:byte_AB02
  FFF2438C  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF24392  F057              bset    #7, [r5].b
  FFF24394  5845              movu.b  [r4], r5
  FFF24396  6105              cmp     #0, r5
  FFF24398  2011              beq.b   loc_FFF243A9  ; XREF OUT: 0xFFF243A9:loc_FFF243A9
  FFF2439A  6115              cmp     #1, r5
  FFF2439C  200D              beq.b   loc_FFF243A9  ; XREF OUT: 0xFFF243A9:loc_FFF243A9
  FFF2439E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF243A4  F054              bset    #4, [r5].b
  FFF243A6  F84400            mov.b   #0, [r4]
loc_FFF243A9:
  ; XREF IN: 0xFFF24398(Code_Near_Jump), 0xFFF2439C(Code_Near_Jump)
  FFF243A9  02                rts
