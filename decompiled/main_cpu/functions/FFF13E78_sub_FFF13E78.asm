; ============================================================================
; Function: sub_FFF13E78
; Address:  0xFFF13E78 - 0xFFF13E82 (size=10 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF678EE (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF678FE (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF679FF (sub_FFF67918) [Code_Near_Call]
;   <- 0xFFF67A7D (sub_FFF67A06) [Code_Near_Call]
;   <- 0xFFF67AD7 (sub_FFF67A8A) [Code_Near_Jump]
;   <- 0xFFF67DBD (sub_FFF67B96) [Code_Near_Call]
; ============================================================================

sub_FFF13E78:
  ; XREF IN: 0xFFF678EE(Code_Near_Call), 0xFFF678FE(Code_Near_Call), 0xFFF679FF(Code_Near_Call), 0xFFF67A7D(Code_Near_Call), 0xFFF67AD7(Code_Near_Jump), 0xFFF67DBD(Code_Near_Call)
  FFF13E78  FB42C62C0000      mov.l   #byte_2CC6, r4  ; XREF OUT: 0x00002CC6:byte_2CC6
  FFF13E7E  F84500            mov.w   #0, [r4]
  FFF13E81  02                rts
