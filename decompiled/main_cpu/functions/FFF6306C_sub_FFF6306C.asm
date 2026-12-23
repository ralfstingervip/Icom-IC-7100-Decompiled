; ============================================================================
; Function: sub_FFF6306C
; Address:  0xFFF6306C - 0xFFF6308B (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67300 (sub_FFF670A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF6306C:
  ; XREF IN: 0xFFF67300(Code_Near_Call)
  FFF6306C  FB5224190000      mov.l   #byte_1924, r5  ; XREF OUT: 0x00001924:byte_1924
  FFF63072  E351              mov.l   r1, [r5]
  FFF63074  FB5228190000      mov.l   #byte_1928, r5  ; XREF OUT: 0x00001928:byte_1928
  FFF6307A  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF63080  E352              mov.l   r2, [r5]
  FFF63082  F84404            mov.b   #4, [r4]
  FFF63085  6681              mov.l   #8, r1
  FFF63087  04C9D5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
