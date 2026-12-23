; ============================================================================
; Function: sub_FFF06C47
; Address:  0xFFF06C47 - 0xFFF06CA3 (size=92 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06BF2 (sub_FFF06BE1) [Code_Near_Call]
;   <- 0xFFF1D10C (sub_FFF1CF3E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF06DD6 (sub_FFF06DD6) [Code_Near_Jump]
; ============================================================================

sub_FFF06C47:
  ; XREF IN: 0xFFF06BF2(Code_Near_Call), 0xFFF1D10C(Code_Near_Call)
  FFF06C47  6605              mov.l   #0, r5
  FFF06C49  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06C4F  C345              mov.b   r5, [r4]
  FFF06C51  FB423D8A0000      mov.l   #byte_8A3D, r4  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06C57  C345              mov.b   r5, [r4]
  FFF06C59  FB423E8A0000      mov.l   #byte_8A3E, r4  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06C5F  C345              mov.b   r5, [r4]
  FFF06C61  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF06C67  C345              mov.b   r5, [r4]
  FFF06C69  FB42408A0000      mov.l   #byte_8A40, r4  ; XREF OUT: 0x00008A40:byte_8A40
  FFF06C6F  C345              mov.b   r5, [r4]
  FFF06C71  FB52BF8A0000      mov.l   #byte_8ABF, r5  ; XREF OUT: 0x00008ABF:byte_8ABF
  FFF06C77  5B11              movu.b  r1, r1
  FFF06C79  F05F              bclr    #7, [r5].b
  FFF06C7B  6151              cmp     #5, r1
  FFF06C7D  210E              bne.b   loc_FFF06C8B  ; XREF OUT: 0xFFF06C8B:loc_FFF06C8B
  FFF06C7F  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06C85  F05F              bclr    #7, [r5].b
  FFF06C87  6631              mov.l   #3, r1
  FFF06C89  2E0F              bra.b   loc_FFF06C98  ; XREF OUT: 0xFFF06C98:loc_FFF06C98
loc_FFF06C8B:
  ; XREF IN: 0xFFF06C7D(Code_Near_Jump)
  FFF06C8B  6161              cmp     #6, r1
  FFF06C8D  1B                bne.s   loc_FFF06C90  ; XREF OUT: 0xFFF06C90:loc_FFF06C90
  FFF06C8E  6651              mov.l   #5, r1
loc_FFF06C90:
  ; XREF IN: 0xFFF06C8D(Code_Near_Jump)
  FFF06C90  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06C96  F057              bset    #7, [r5].b
loc_FFF06C98:
  ; XREF IN: 0xFFF06C89(Code_Near_Jump)
  FFF06C98  FB52388A0000      mov.l   #byte_8A38, r5  ; XREF OUT: 0x00008A38:byte_8A38
  FFF06C9E  C351              mov.b   r1, [r5]
  FFF06CA0  383601            bra.w   sub_FFF06DD6  ; XREF OUT: 0xFFF06DD6:sub_FFF06DD6
