; ============================================================================
; Function: sub_FFF30F76
; Address:  0xFFF30F76 - 0xFFF30F81 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3115D (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF313A6 (sub_FFF312EB) [Code_Near_Call]
; ============================================================================

sub_FFF30F76:
  ; XREF IN: 0xFFF3115D(Code_Near_Call), 0xFFF313A6(Code_Near_Call)
  FFF30F76  FB2277B10000      mov.l   #byte_B177, r2  ; XREF OUT: 0x0000B177:byte_B177
  FFF30F7C  6633              mov.l   #3, r3
  FFF30F7E  7F8F              smovf
  FFF30F80  02                rts
