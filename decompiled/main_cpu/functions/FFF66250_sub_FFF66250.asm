; ============================================================================
; Function: sub_FFF66250
; Address:  0xFFF66250 - 0xFFF6626B (size=27 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF21FFF (sub_FFF21FFB) [Code_Near_Call]
;   <- 0xFFF66280 (sub_FFF6626B) [Code_Near_Jump]
;   <- 0xFFF66289 (sub_FFF66283) [Code_Near_Call]
;   <- 0xFFF66586 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF665A4 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF6A95A (sub_FFF6A95A) [Code_Near_Call]
;   <- 0xFFF6B000 (sub_FFF6AFB8) [Code_Near_Call]
; ============================================================================

sub_FFF66250:
  ; XREF IN: 0xFFF21FFF(Code_Near_Call), 0xFFF66280(Code_Near_Jump), 0xFFF66289(Code_Near_Call), 0xFFF66586(Code_Near_Call), 0xFFF665A4(Code_Near_Call), 0xFFF6A95A(Code_Near_Call), 0xFFF6B000(Code_Near_Call)
  FFF66250  6605              mov.l   #0, r5
  FFF66252  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF66258  C345              mov.b   r5, [r4]
  FFF6625A  FB42D51A0100      mov.l   #byte_11AD5, r4  ; XREF OUT: 0x00011AD5:byte_11AD5
  FFF66260  C345              mov.b   r5, [r4]
  FFF66262  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF66268  F054              bset    #4, [r5].b
  FFF6626A  02                rts
