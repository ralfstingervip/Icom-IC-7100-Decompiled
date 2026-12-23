; ============================================================================
; Function: sub_FFF50685
; Address:  0xFFF50685 - 0xFFF5069E (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF420DF (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF4215B (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF42161 (sub_FFF41F9C) [Code_Near_Call]
; ============================================================================

sub_FFF50685:
  ; XREF IN: 0xFFF420DF(Code_Near_Call), 0xFFF4215B(Code_Near_Call), 0xFFF42161(Code_Near_Call)
  FFF50685  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF5068B  5845              movu.b  [r4], r5
  FFF5068D  6105              cmp     #0, r5
  FFF5068F  200E              beq.b   loc_FFF5069D  ; XREF OUT: 0xFFF5069D:loc_FFF5069D
  FFF50691  6605              mov.l   #0, r5
  FFF50693  C345              mov.b   r5, [r4]
  FFF50695  FB42C83F0000      mov.l   #byte_3FC8, r4  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF5069B  D345              mov.w   r5, [r4]
loc_FFF5069D:
  ; XREF IN: 0xFFF5068F(Code_Near_Jump)
  FFF5069D  02                rts
