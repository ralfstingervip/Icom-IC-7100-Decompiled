; ============================================================================
; Function: sub_FFF4B6D7
; Address:  0xFFF4B6D7 - 0xFFF4B6F6 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF385FF (sub_FFF385EF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF59A76 (sub_FFF59A76) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Jump]
; ============================================================================

sub_FFF4B6D7:
  ; XREF IN: 0xFFF385FF(Code_Near_Call)
  FFF4B6D7  FB521AD60000      mov.l   #byte_D61A, r5  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B6DD  5851              movu.b  [r5], r1
  FFF4B6DF  0597E300          bsr.a   sub_FFF59A76  ; XREF OUT: 0xFFF59A76:sub_FFF59A76
  FFF4B6E3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4B6E9  B94D              movu.w  0Ah[r4], r5
  FFF4B6EB  75558C            cmp     #-74h, r5
  FFF4B6EE  1D                bne.s   loc_FFF4B6F3  ; XREF OUT: 0xFFF4B6F3:loc_FFF4B6F3
  FFF4B6EF  058008FF          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF4B6F3:
  ; XREF IN: 0xFFF4B6EE(Code_Near_Jump)
  FFF4B6F3  387BFD            bra.w   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
