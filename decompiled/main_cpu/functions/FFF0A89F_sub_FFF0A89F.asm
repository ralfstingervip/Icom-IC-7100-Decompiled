; ============================================================================
; Function: sub_FFF0A89F
; Address:  0xFFF0A89F - 0xFFF0A8D4 (size=53 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
; ============================================================================

sub_FFF0A89F:
  ; XREF IN: 0xFFF7DA7C(Data_Offset)
  FFF0A89F  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A8A5  B251              movu.b  8[r5], r1
  FFF0A8A7  F55709            btst    #7, 9[r5].b
  FFF0A8AA  FCDB22            scgeu.l r2
  FFF0A8AD  64F1              and     #0Fh, r1
  FFF0A8AF  05D83B00          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF0A8B3  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A8B9  B253              movu.b  8[r5], r3
  FFF0A8BB  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF0A8C1  EF12              mov.l   r1, r2
  FFF0A8C3  6843              shlr    #4, r3
  FFF0A8C5  5851              movu.b  [r5], r1
  FFF0A8C7  5B33              movu.b  r3, r3
  FFF0A8C9  05570001          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF0A8CD  7551FF            cmp     #-1, r1
  FFF0A8D0  FCDB10            sceq.l  r1
  FFF0A8D3  02                rts
