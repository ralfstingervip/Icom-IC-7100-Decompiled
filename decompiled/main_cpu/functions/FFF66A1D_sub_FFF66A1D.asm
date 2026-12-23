; ============================================================================
; Function: sub_FFF66A1D
; Address:  0xFFF66A1D - 0xFFF66A3C (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66644 (sub_FFF665E6) [Code_Near_Call]
; ============================================================================

sub_FFF66A1D:
  ; XREF IN: 0xFFF66644(Code_Near_Call)
  FFF66A1D  FB32F0200000      mov.l   #byte_20F0, r3  ; XREF OUT: 0x000020F0:byte_20F0
  FFF66A23  5835              movu.b  [r3], r5
  FFF66A25  6604              mov.l   #0, r4
  FFF66A27  7555FF            cmp     #-1, r5
  FFF66A2A  200F              beq.b   loc_FFF66A39  ; XREF OUT: 0xFFF66A39:loc_FFF66A39
  FFF66A2C  EF53              mov.l   r5, r3
  FFF66A2E  FB42981E0000      mov.l   #byte_1E98, r4  ; XREF OUT: 0x00001E98:byte_1E98
  FFF66A34  75133C            mul     #3Ch, r3 ; '<'
  FFF66A37  4B34              add     r3, r4
loc_FFF66A39:
  ; XREF IN: 0xFFF66A2A(Code_Near_Jump)
  FFF66A39  EF41              mov.l   r4, r1
  FFF66A3B  02                rts
