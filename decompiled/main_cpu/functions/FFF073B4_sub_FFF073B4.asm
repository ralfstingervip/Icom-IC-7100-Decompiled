; ============================================================================
; Function: sub_FFF073B4
; Address:  0xFFF073B4 - 0xFFF073D9 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF07E6D (sub_FFF07E0E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
; ============================================================================

sub_FFF073B4:
  ; XREF IN: 0xFFF07E6D(Code_Near_Call)
  FFF073B4  6E67              pushm   r6-r7
  FFF073B6  6622              mov.l   #2, r2
  FFF073B8  EF16              mov.l   r1, r6
  FFF073BA  05193701          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF073BE  6607              mov.l   #0, r7
  FFF073C0  6101              cmp     #0, r1
  FFF073C2  2012              beq.b   loc_FFF073D4  ; XREF OUT: 0xFFF073D4:loc_FFF073D4
  FFF073C4  EF61              mov.l   r6, r1
  FFF073C6  05A53501          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF073CA  6111              cmp     #1, r1
  FFF073CC  2908              blt.b   loc_FFF073D4  ; XREF OUT: 0xFFF073D4:loc_FFF073D4
  FFF073CE  6151              cmp     #5, r1
  FFF073D0  2A04              bgt.b   loc_FFF073D4  ; XREF OUT: 0xFFF073D4:loc_FFF073D4
  FFF073D2  EF17              mov.l   r1, r7
loc_FFF073D4:
  ; XREF IN: 0xFFF073C2(Code_Near_Jump), 0xFFF073CC(Code_Near_Jump), 0xFFF073D0(Code_Near_Jump)
  FFF073D4  5B71              movu.b  r7, r1
  FFF073D6  3F6702            rtsd    #8, r6-r7
