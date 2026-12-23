; ============================================================================
; Function: sub_FFF08304
; Address:  0xFFF08304 - 0xFFF0832A (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09C9C (sub_FFF09C87) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
; ============================================================================

sub_FFF08304:
  ; XREF IN: 0xFFF09C9C(Code_Near_Call)
  FFF08304  6E67              pushm   r6-r7
  FFF08306  6622              mov.l   #2, r2
  FFF08308  EF17              mov.l   r1, r7
  FFF0830A  05C92701          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0830E  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF08313  6101              cmp     #0, r1
  FFF08315  2010              beq.b   loc_FFF08325  ; XREF OUT: 0xFFF08325:loc_FFF08325
  FFF08317  EF71              mov.l   r7, r1
  FFF08319  05522601          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF0831D  76010F27          cmp     #270Fh, r1
  FFF08321  2A04              bgt.b   loc_FFF08325  ; XREF OUT: 0xFFF08325:loc_FFF08325
  FFF08323  EF16              mov.l   r1, r6
loc_FFF08325:
  ; XREF IN: 0xFFF08315(Code_Near_Jump), 0xFFF08321(Code_Near_Jump)
  FFF08325  EF61              mov.l   r6, r1
  FFF08327  3F6702            rtsd    #8, r6-r7
