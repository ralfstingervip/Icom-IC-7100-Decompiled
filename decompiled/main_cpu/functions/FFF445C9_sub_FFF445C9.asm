; ============================================================================
; Function: sub_FFF445C9
; Address:  0xFFF445C9 - 0xFFF445D2 (size=9 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF35EE8 (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF3CD11 (sub_FFF3CD11) [Code_Near_Jump]
;   <- 0xFFF44641 (sub_FFF4463C) [Code_Near_Jump]
;   <- 0xFFF44664 (sub_FFF44643) [Code_Near_Call]
;   <- 0xFFF4DDC6 (sub_FFF4DD8B) [Code_Near_Call]
;   <- 0xFFF4EACE (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EAEB (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF445C9:
  ; XREF IN: 0xFFF35EE8(Code_Near_Call), 0xFFF3CD11(Code_Near_Jump), 0xFFF44641(Code_Near_Jump), 0xFFF44664(Code_Near_Call), 0xFFF4DDC6(Code_Near_Call), 0xFFF4EACE(Code_Near_Call), 0xFFF4EAEB(Code_Near_Call)
  FFF445C9  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445CF  F05F              bclr    #7, [r5].b
  FFF445D1  02                rts
