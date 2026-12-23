; ============================================================================
; Function: sub_FFF5DFEC
; Address:  0xFFF5DFEC - 0xFFF5E008 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65582 (sub_FFF654BE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DFEC:
  ; XREF IN: 0xFFF65582(Code_Near_Call)
  FFF5DFEC  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5DFF2  E351              mov.l   r1, [r5]
  FFF5DFF4  FB5208150000      mov.l   #byte_1508, r5  ; XREF OUT: 0x00001508:byte_1508
  FFF5DFFA  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E000  E352              mov.l   r2, [r5]
  FFF5E002  F8442C            mov.b   #2Ch, [r4] ; ','
  FFF5E005  3866FB            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
