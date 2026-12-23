; ============================================================================
; Function: sub_FFF14587
; Address:  0xFFF14587 - 0xFFF145AE (size=39 bytes, chunks=1)
; Callers (31):
;   <- 0xFFF15657 (sub_FFF15617) [Code_Near_Jump]
;   <- 0xFFF157F2 (sub_FFF157D2) [Code_Near_Jump]
;   <- 0xFFF15A88 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15AC5 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15B13 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15B72 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15CD8 (sub_FFF15C65) [Code_Near_Call]
;   <- 0xFFF15D27 (sub_FFF15C65) [Code_Near_Call]
;   <- 0xFFF15DC1 (sub_FFF15D58) [Code_Near_Call]
;   <- 0xFFF15E15 (sub_FFF15DD7) [Code_Near_Call]
;   <- 0xFFF15F34 (sub_FFF15E38) [Code_Near_Call]
;   <- 0xFFF16096 (sub_FFF1604D) [Code_Near_Call]
;   <- 0xFFF16797 (sub_FFF16738) [Code_Near_Call]
;   <- 0xFFF16B62 (sub_FFF16B2A) [Code_Near_Call]
;   <- 0xFFF23C6C (sub_FFF23C03) [Code_Near_Call]
;   <- 0xFFF23D6F (sub_FFF23D59) [Code_Near_Call]
;   <- 0xFFF23DA0 (sub_FFF23D86) [Code_Near_Call]
;   <- 0xFFF23EC6 (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF23EE3 (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF23FF4 (sub_FFF23FCF) [Code_Near_Call]
;   <- 0xFFF24007 (sub_FFF23FFD) [Code_Near_Call]
;   <- 0xFFF24094 (sub_FFF24089) [Code_Near_Call]
;   <- 0xFFF240F9 (sub_FFF240BF) [Code_Near_Call]
;   <- 0xFFF24170 (sub_FFF2416A) [Code_Near_Call]
;   <- 0xFFF241AB (sub_FFF2418E) [Code_Near_Call]
;   <- 0xFFF24233 (sub_FFF24229) [Code_Near_Call]
;   <- 0xFFF24271 (sub_FFF2426B) [Code_Near_Call]
;   <- 0xFFF51306 (sub_FFF512F7) [Code_Near_Call]
;   <- 0xFFF53CEF (sub_FFF53CE1) [Code_Near_Call]
;   <- 0xFFF55666 (sub_FFF55657) [Code_Near_Jump]
;   <- 0xFFF56CC2 (sub_FFF56CAC) [Code_Near_Call]
; ============================================================================

sub_FFF14587:
  ; XREF IN: 0xFFF15657(Code_Near_Jump), 0xFFF157F2(Code_Near_Jump), 0xFFF15A88(Code_Near_Call), 0xFFF15AC5(Code_Near_Call), 0xFFF15B13(Code_Near_Call), 0xFFF15B72(Code_Near_Call), 0xFFF15CD8(Code_Near_Call), 0xFFF15D27(Code_Near_Call), ... (+23)
  FFF14587  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF1458D  F057              bset    #7, [r5].b
  FFF1458F  5B11              movu.b  r1, r1
  FFF14591  FB421CA80000      mov.l   #byte_A81C, r4  ; XREF OUT: 0x0000A81C:byte_A81C
  FFF14597  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1459D  6111              cmp     #1, r1
  FFF1459F  FCD040            sceq.b  [r4]
  FFF145A2  3C5300            mov.b   #0, 3[r5]
  FFF145A5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF145AB  F054              bset    #4, [r5].b
  FFF145AD  02                rts
