; ============================================================================
; Function: sub_FFF54F8D
; Address:  0xFFF54F8D - 0xFFF54F9A (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55CF1 (sub_FFF55CF1) [Code_Near_Jump]
; ============================================================================

sub_FFF54F8D:
  ; XREF IN: 0xFFF55CF1(Code_Near_Jump)
  FFF54F8D  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF54F93  F15F67            bclr    #7, 67h[r5].b
  FFF54F96  F15E67            bclr    #6, 67h[r5].b
  FFF54F99  02                rts
