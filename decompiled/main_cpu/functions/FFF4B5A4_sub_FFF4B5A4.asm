; ============================================================================
; Function: sub_FFF4B5A4
; Address:  0xFFF4B5A4 - 0xFFF4B5C0 (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B522 (sub_FFF4B522) [Code_Near_Call]
;   <- 0xFFF4B5C4 (sub_FFF37ADE) [Code_Near_Call]
; ============================================================================

sub_FFF4B5A4:
  ; XREF IN: 0xFFF4B522(Code_Near_Call), 0xFFF4B5C4(Code_Near_Call)
  FFF4B5A4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4B5AA  B94D              movu.w  0Ah[r4], r5
  FFF4B5AC  6601              mov.l   #0, r1
  FFF4B5AE  75558B            cmp     #-75h, r5
  FFF4B5B1  200C              beq.b   loc_FFF4B5BD  ; XREF OUT: 0xFFF4B5BD:loc_FFF4B5BD
  FFF4B5B3  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B5B9  B0C1              movu.b  2[r4], r1
  FFF4B5BB  6211              add     #1, r1
loc_FFF4B5BD:
  ; XREF IN: 0xFFF4B5B1(Code_Near_Jump)
  FFF4B5BD  5B11              movu.b  r1, r1
  FFF4B5BF  02                rts
