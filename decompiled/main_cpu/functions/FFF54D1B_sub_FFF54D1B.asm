; ============================================================================
; Function: sub_FFF54D1B
; Address:  0xFFF54D1B - 0xFFF54D2B (size=16 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF2C72E (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF348B6 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF3CD2E (sub_FFF3CD22) [Code_Near_Jump]
;   <- 0xFFF3CD32 (sub_FFF3CD32) [Code_Near_Jump]
;   <- 0xFFF544D3 (sub_FFF544D3) [Code_Near_Call]
;   <- 0xFFF5453E (sub_FFF54525) [Code_Near_Jump]
;   <- 0xFFF54D4E (sub_FFF54D2B) [Code_Near_Call]
;   <- 0xFFF55CFE (sub_FFF55CF4) [Code_Near_Jump]
;   <- 0xFFF5B81B (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5C1CC (sub_FFF5C180) [Code_Near_Call]
;   <- 0xFFF5C20B (sub_FFF5C1D3) [Code_Near_Call]
;   <- 0xFFF5C567 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C602 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF54D1B:
  ; XREF IN: 0xFFF2C72E(Code_Near_Call), 0xFFF348B6(Code_Near_Call), 0xFFF3CD2E(Code_Near_Jump), 0xFFF3CD32(Code_Near_Jump), 0xFFF544D3(Code_Near_Call), 0xFFF5453E(Code_Near_Jump), 0xFFF54D4E(Code_Near_Call), 0xFFF55CFE(Code_Near_Jump), ... (+5)
  FFF54D1B  05DC0FFE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF54D1F  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54D25  F051              bset    #1, [r5].b
  FFF54D27  04ED0FFE          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
