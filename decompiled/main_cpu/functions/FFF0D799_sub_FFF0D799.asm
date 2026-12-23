; ============================================================================
; Function: sub_FFF0D799
; Address:  0xFFF0D799 - 0xFFF0D815 (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A7B9 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0C3B9 (sub_FFF0C3B9) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF6BC1D (sub_FFF6BC1D) [Code_Near_Call]
; ============================================================================

sub_FFF0D799:
  ; XREF IN: 0xFFF6A7B9(Code_Near_Call)
  FFF0D799  FB32708B0000      mov.l   #byte_8B70, r3  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0D79F  5835              movu.b  [r3], r5
  FFF0D7A1  6105              cmp     #0, r5
  FFF0D7A3  2171              bne.b   loc_FFF0D814  ; XREF OUT: 0xFFF0D814:loc_FFF0D814
  FFF0D7A5  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0D7AB  F84401            mov.b   #1, [r4]
  FFF0D7AE  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D7B4  6601              mov.l   #0, r1
  FFF0D7B6  F15A12            bclr    #2, 12h[r5].b
  FFF0D7B9  3900EC            bsr.w   sub_FFF0C3B9  ; XREF OUT: 0xFFF0C3B9:sub_FFF0C3B9
  FFF0D7BC  6612              mov.l   #1, r2
  FFF0D7BE  EF21              mov.l   r2, r1
  FFF0D7C0  05C38A05          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF0D7C4  05851A06          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF0D7C8  6601              mov.l   #0, r1
  FFF0D7CA  05891A06          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF0D7CE  6601              mov.l   #0, r1
  FFF0D7D0  05F00106          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF0D7D4  0549E405          bsr.a   sub_FFF6BC1D  ; XREF OUT: 0xFFF6BC1D:sub_FFF6BC1D
  FFF0D7D8  6605              mov.l   #0, r5
  FFF0D7DA  FB42718B0000      mov.l   #byte_8B71, r4  ; XREF OUT: 0x00008B71:byte_8B71
  FFF0D7E0  C345              mov.b   r5, [r4]
  FFF0D7E2  FB42C58B0000      mov.l   #byte_8BC5, r4  ; XREF OUT: 0x00008BC5:byte_8BC5
  FFF0D7E8  C345              mov.b   r5, [r4]
  FFF0D7EA  FB42C68B0000      mov.l   #byte_8BC6, r4  ; XREF OUT: 0x00008BC6:byte_8BC6
  FFF0D7F0  F844FF            mov.b   #-1, [r4]
  FFF0D7F3  FB4208040000      mov.l   #byte_408, r4  ; XREF OUT: 0x00000408:byte_408
  FFF0D7F9  E345              mov.l   r5, [r4]
  FFF0D7FB  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0D801  C345              mov.b   r5, [r4]
  FFF0D803  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0D809  FB32708B0000      mov.l   #byte_8B70, r3  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0D80F  C345              mov.b   r5, [r4]
  FFF0D811  F83409            mov.b   #9, [r3]
loc_FFF0D814:
  ; XREF IN: 0xFFF0D7A3(Code_Near_Jump)
  FFF0D814  02                rts
