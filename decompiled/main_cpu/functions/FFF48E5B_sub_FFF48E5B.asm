; ============================================================================
; Function: sub_FFF48E5B
; Address:  0xFFF48E5B - 0xFFF48EA2 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49179 (sub_FFF46DA1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF47FB5 (sub_FFF47FB5) [Code_Near_Call]
;   -> 0xFFF4A7D6 (sub_FFF4A7D6) [Code_Near_Call]
;   -> 0xFFF4A6F7 (sub_FFF4A6F7) [Code_Near_Call]
; ============================================================================

sub_FFF48E5B:
  ; XREF IN: 0xFFF49179(Code_Near_Call)
  FFF48E5B  7EA6              push.l  r6
  FFF48E5D  5B22              movu.b  r2, r2
  FFF48E5F  EF16              mov.l   r1, r6
  FFF48E61  3954F1            bsr.w   sub_FFF47FB5  ; XREF OUT: 0xFFF47FB5:sub_FFF47FB5
  FFF48E64  6101              cmp     #0, r1
  FFF48E66  2132              bne.b   loc_FFF48E98  ; XREF OUT: 0xFFF48E98:loc_FFF48E98
  FFF48E68  FB12300B0000      mov.l   #byte_B30, r1  ; XREF OUT: 0x00000B30:byte_B30
  FFF48E6E  6613              mov.l   #1, r3
  FFF48E70  EF62              mov.l   r6, r2
  FFF48E72  396419            bsr.w   sub_FFF4A7D6  ; XREF OUT: 0xFFF4A7D6:sub_FFF4A7D6
  FFF48E75  FB12320B0000      mov.l   #byte_B32, r1  ; XREF OUT: 0x00000B32:byte_B32
  FFF48E7B  6653              mov.l   #5, r3
  FFF48E7D  EF62              mov.l   r6, r2
  FFF48E7F  397818            bsr.w   sub_FFF4A6F7  ; XREF OUT: 0xFFF4A6F7:sub_FFF4A6F7
  FFF48E82  FB42300B0000      mov.l   #byte_B30, r4  ; XREF OUT: 0x00000B30:byte_B30
  FFF48E88  5C45              movu.w  [r4], r5
  FFF48E8A  76056801          cmp     #168h, r5
  FFF48E8E  240A              bgtu.b  loc_FFF48E98  ; XREF OUT: 0xFFF48E98:loc_FFF48E98
  FFF48E90  B84D              movu.w  2[r4], r5
  FFF48E92  76050F27          cmp     #270Fh, r5
  FFF48E96  2507              bleu.b  loc_FFF48E9D  ; XREF OUT: 0xFFF48E9D:loc_FFF48E9D
loc_FFF48E98:
  ; XREF IN: 0xFFF48E66(Code_Near_Jump), 0xFFF48E8E(Code_Near_Jump)
  FFF48E98  6601              mov.l   #0, r1
  FFF48E9A  3F6601            rtsd    #4, r6-r6
loc_FFF48E9D:
  ; XREF IN: 0xFFF48E96(Code_Near_Jump)
  FFF48E9D  6611              mov.l   #1, r1
  FFF48E9F  3F6601            rtsd    #4, r6-r6
