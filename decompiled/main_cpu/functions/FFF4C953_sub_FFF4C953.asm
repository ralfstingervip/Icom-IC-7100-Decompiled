; ============================================================================
; Function: sub_FFF4C953
; Address:  0xFFF4C953 - 0xFFF4C976 (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BB9E (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3B70E (sub_FFF3B6FA) [Code_Near_Call]
;   <- 0xFFF3B7C3 (sub_FFF3B7AF) [Code_Near_Call]
; ============================================================================

sub_FFF4C953:
  ; XREF IN: 0xFFF1BB9E(Code_Near_Call), 0xFFF3B70E(Code_Near_Call), 0xFFF3B7C3(Code_Near_Call)
  FFF4C953  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C959  F15F02            bclr    #7, 2[r5].b
  FFF4C95C  F15E02            bclr    #6, 2[r5].b
  FFF4C95F  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4C965  6683              mov.l   #8, r3
  FFF4C967  754220            mov.l   #20h, r2 ; ' '
  FFF4C96A  7F88              sstr.b
  FFF4C96C  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C972  F15F0B            bclr    #7, 0Bh[r5].b
  FFF4C975  02                rts
