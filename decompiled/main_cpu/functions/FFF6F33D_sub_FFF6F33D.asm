; ============================================================================
; Function: sub_FFF6F33D
; Address:  0xFFF6F33D - 0xFFF6F34E (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F2C3 (sub_FFF6F2B1) [Code_Near_Call]
;   <- 0xFFF6F2EA (sub_FFF6F2CF) [Code_Near_Call]
; ============================================================================

sub_FFF6F33D:
  ; XREF IN: 0xFFF6F2C3(Code_Near_Call), 0xFFF6F2EA(Code_Near_Call)
  FFF6F33D  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6F343  EC45              mov.l   [r4], r5
  FFF6F345  FB42A0270000      mov.l   #byte_27A0, r4  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F34B  A0C5              mov.l   r5, 8[r4]
  FFF6F34D  02                rts
