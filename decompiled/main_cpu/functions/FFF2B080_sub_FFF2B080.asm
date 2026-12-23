; ============================================================================
; Function: sub_FFF2B080
; Address:  0xFFF2B080 - 0xFFF2B094 (size=20 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1B923 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BAC4 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BB0A (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF2B080:
  ; XREF IN: 0xFFF1B923(Code_Near_Call), 0xFFF1BAC4(Code_Near_Call), 0xFFF1BB0A(Code_Near_Call)
  FFF2B080  7545FF            mov.l   #-1, r5
  FFF2B083  FB42A6D50000      mov.l   #byte_D5A6, r4  ; XREF OUT: 0x0000D5A6:byte_D5A6
  FFF2B089  C345              mov.b   r5, [r4]
  FFF2B08B  FB42A7D50000      mov.l   #byte_D5A7, r4  ; XREF OUT: 0x0000D5A7:byte_D5A7
  FFF2B091  C345              mov.b   r5, [r4]
  FFF2B093  02                rts
