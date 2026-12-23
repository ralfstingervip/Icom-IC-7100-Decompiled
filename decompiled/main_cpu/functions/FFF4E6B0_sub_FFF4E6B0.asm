; ============================================================================
; Function: sub_FFF4E6B0
; Address:  0xFFF4E6B0 - 0xFFF4E732 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EBC2 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF4E840 (sub_FFF4E840) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF4E6B0:
  ; XREF IN: 0xFFF4EBC2(Code_Near_Call)
  FFF4E6B0  7EA6              push.l  r6
  FFF4E6B2  6040              sub     #4, sp
  FFF4E6B4  052287FE          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF4E6B8  6606              mov.l   #0, r6
  FFF4E6BA  6111              cmp     #1, r1
  FFF4E6BC  2118              bne.b   loc_FFF4E6D4  ; XREF OUT: 0xFFF4E6D4:loc_FFF4E6D4
  FFF4E6BE  050A87FE          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF4E6C2  6111              cmp     #1, r1
  FFF4E6C4  2117              bne.b   loc_FFF4E6DB  ; XREF OUT: 0xFFF4E6DB:loc_FFF4E6DB
  FFF4E6C6  FB420CD40000      mov.l   #byte_D40C, r4  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF4E6CC  B145              movu.b  4[r4], r5
  FFF4E6CE  64F5              and     #0Fh, r5
  FFF4E6D0  6185              cmp     #8, r5
  FFF4E6D2  11                beq.s   loc_FFF4E6DB  ; XREF OUT: 0xFFF4E6DB:loc_FFF4E6DB
  FFF4E6D3  0A                bra.s   loc_FFF4E6DD  ; XREF OUT: 0xFFF4E6DD:loc_FFF4E6DD
loc_FFF4E6D4:
  ; XREF IN: 0xFFF4E6BC(Code_Near_Jump)
  FFF4E6D4  05CDF5FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4E6D8  6181              cmp     #8, r1
  FFF4E6DA  1B                bne.s   loc_FFF4E6DD  ; XREF OUT: 0xFFF4E6DD:loc_FFF4E6DD
loc_FFF4E6DB:
  ; XREF IN: 0xFFF4E6C4(Code_Near_Jump), 0xFFF4E6D2(Code_Near_Jump)
  FFF4E6DB  6616              mov.l   #1, r6
loc_FFF4E6DD:
  ; XREF IN: 0xFFF4E6D3(Code_Near_Jump), 0xFFF4E6DA(Code_Near_Jump)
  FFF4E6DD  FB32FFE60000      mov.l   #byte_E6FF, r3  ; XREF OUT: 0x0000E6FF:byte_E6FF
  FFF4E6E3  4436              cmp     [r3], r6
  FFF4E6E5  204A              beq.b   loc_FFF4E72F  ; XREF OUT: 0xFFF4E72F:loc_FFF4E72F
  FFF4E6E7  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4E6ED  C336              mov.b   r6, [r3]
  FFF4E6EF  C040              mov.b   [r4], 4+var_4[sp]
  FFF4E6F1  394F01            bsr.w   sub_FFF4E840  ; XREF OUT: 0xFFF4E840:sub_FFF4E840
  FFF4E6F4  6605              mov.l   #0, r5
  FFF4E6F6  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4E6FC  C345              mov.b   r5, [r4]
  FFF4E6FE  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E704  C345              mov.b   r5, [r4]
  FFF4E706  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4E70C  F445              btst    #5, [r4].b
  FFF4E70E  FCDB52            scgeu.l r5
  FFF4E711  EF53              mov.l   r5, r3
  FFF4E713  F405              btst    #5, [sp].b
  FFF4E715  FCDB52            scgeu.l r5
  FFF4E718  4753              cmp     r5, r3
  FFF4E71A  2111              bne.b   loc_FFF4E72B  ; XREF OUT: 0xFFF4E72B:loc_FFF4E72B
  FFF4E71C  F444              btst    #4, [r4].b
  FFF4E71E  FCDB52            scgeu.l r5
  FFF4E721  EF54              mov.l   r5, r4
  FFF4E723  F404              btst    #4, [sp].b
  FFF4E725  FCDB52            scgeu.l r5
  FFF4E728  4754              cmp     r5, r4
  FFF4E72A  15                beq.s   loc_FFF4E72F  ; XREF OUT: 0xFFF4E72F:loc_FFF4E72F
loc_FFF4E72B:
  ; XREF IN: 0xFFF4E71A(Code_Near_Jump)
  FFF4E72B  05DDF6FF          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF4E72F:
  ; XREF IN: 0xFFF4E6E5(Code_Near_Jump), 0xFFF4E72A(Code_Near_Jump)
  FFF4E72F  3F6602            rtsd    #8, r6-r6
