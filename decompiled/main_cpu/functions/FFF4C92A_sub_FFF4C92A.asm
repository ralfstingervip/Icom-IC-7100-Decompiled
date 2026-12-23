; ============================================================================
; Function: sub_FFF4C92A
; Address:  0xFFF4C92A - 0xFFF4C953 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51F06 (sub_FFF51E7A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D1A2 (sub_FFF4D1A2) [Code_Near_Call]
;   -> 0xFFF4D1B1 (sub_FFF4D1B1) [Code_Near_Call]
; ============================================================================

sub_FFF4C92A:
  ; XREF IN: 0xFFF51F06(Code_Near_Call)
  FFF4C92A  6E67              pushm   r6-r7
  FFF4C92C  FB42243B0000      mov.l   #byte_3B24, r4  ; XREF OUT: 0x00003B24:byte_3B24
  FFF4C932  5C45              movu.w  [r4], r5
  FFF4C934  EF16              mov.l   r1, r6
  FFF4C936  5B51              movu.b  r5, r1
  FFF4C938  EF27              mov.l   r2, r7
  FFF4C93A  05680800          bsr.a   sub_FFF4D1A2  ; XREF OUT: 0xFFF4D1A2:sub_FFF4D1A2
  FFF4C93E  E361              mov.l   r1, [r6]
  FFF4C940  FB42243B0000      mov.l   #byte_3B24, r4  ; XREF OUT: 0x00003B24:byte_3B24
  FFF4C946  5C45              movu.w  [r4], r5
  FFF4C948  5B51              movu.b  r5, r1
  FFF4C94A  05670800          bsr.a   sub_FFF4D1B1  ; XREF OUT: 0xFFF4D1B1:sub_FFF4D1B1
  FFF4C94E  C371              mov.b   r1, [r7]
  FFF4C950  3F6702            rtsd    #8, r6-r7
