; ============================================================================
; Function: sub_FFF4D0F5
; Address:  0xFFF4D0F5 - 0xFFF4D105 (size=137 bytes, chunks=2)
; Callers (8):
;   <- 0xFFF4D230 (sub_FFF4D22C) [Code_Near_Jump]
;   <- 0xFFF4DB54 (sub_FFF37FCC) [Code_Near_Call]
;   <- 0xFFF4DB84 (sub_FFF4DB72) [Code_Near_Call]
;   <- 0xFFF5189D (sub_FFF5185C) [Code_Near_Call]
;   <- 0xFFF51957 (sub_FFF5192B) [Code_Near_Call]
;   <- 0xFFF5199F (sub_FFF51988) [Code_Near_Call]
;   <- 0xFFF519ED (sub_FFF519D5) [Code_Near_Call]
;   <- 0xFFF51B58 (sub_FFF51B28) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D0F5..0xFFF4D105 ---
sub_FFF4D0F5:
  ; XREF IN: 0xFFF4DB54(Code_Near_Call), 0xFFF4DB84(Code_Near_Call), 0xFFF5189D(Code_Near_Call), 0xFFF51957(Code_Near_Call), 0xFFF5199F(Code_Near_Call), 0xFFF519ED(Code_Near_Call), 0xFFF51B58(Code_Near_Call)
  FFF4D0F5  5B22              movu.b  r2, r2
  FFF4D0F7  6102              cmp     #0, r2
  FFF4D0F9  14                beq.s   loc_FFF4D0FD  ; XREF OUT: 0xFFF4D0FD:loc_FFF4D0FD
  FFF4D0FA  6622              mov.l   #2, r2
  FFF4D0FC  0B                bra.s   loc_FFF4D0FF  ; XREF OUT: 0xFFF4D0FF:loc_FFF4D0FF
loc_FFF4D0FD:
  ; XREF IN: 0xFFF4D0F9(Code_Near_Jump)
  FFF4D0FD  6612              mov.l   #1, r2
loc_FFF4D0FF:
  ; XREF IN: 0xFFF4D0FC(Code_Near_Jump)
  FFF4D0FF  5B11              movu.b  r1, r1
  FFF4D101  04E6C700          bra.a   loc_FFF598E7  ; XREF OUT: 0xFFF598E7:loc_FFF598E7
; --- Chunk 0xFFF598E7..0xFFF59960 ---
loc_FFF598E7:
  ; XREF IN: 0xFFF4D101(Code_Near_Jump), 0xFFF4D230(Code_Near_Jump)
  FFF598E7  6E69              pushm   r6-r9
  FFF598E9  5B11              movu.b  r1, r1
  FFF598EB  FB52A1CE0000      mov.l   #byte_CEA1, r5  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF598F1  FED156            movu.w  [r1, r5], r6
  FFF598F4  FB326C430000      mov.l   #byte_436C, r3  ; XREF OUT: 0x0000436C:byte_436C
  FFF598FA  FB8EFFFF00        mov.l   #byte_FFFF, r8  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF598FF  06C436            cmp     [r3].uw, r6
  FFF59902  2859              bge.b   loc_FFF5995B  ; XREF OUT: 0xFFF5995B:loc_FFF5995B
  FFF59904  5B27              movu.b  r2, r7
  FFF59906  6107              cmp     #0, r7
  FFF59908  2051              beq.b   loc_FFF59959  ; XREF OUT: 0xFFF59959:loc_FFF59959
  FFF5990A  3986F6            bsr.w   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF5990D  4B61              add     r6, r1
  FFF5990F  5F19              movu.w  r1, r9
  FFF59911  6117              cmp     #1, r7
  FFF59913  2034              beq.b   loc_FFF59947  ; XREF OUT: 0xFFF59947:loc_FFF59947
  FFF59915  6127              cmp     #2, r7
  FFF59917  211D              bne.b   loc_FFF59934  ; XREF OUT: 0xFFF59934:loc_FFF59934
loc_FFF59919:
  ; XREF IN: 0xFFF59932(Code_Near_Jump)
  FFF59919  5F66              movu.w  r6, r6
  FFF5991B  4796              cmp     r9, r6
  FFF5991D  283E              bge.b   loc_FFF5995B  ; XREF OUT: 0xFFF5995B:loc_FFF5995B
  FFF5991F  EF61              mov.l   r6, r1
  FFF59921  3961F3            bsr.w   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF59924  6101              cmp     #0, r1
  FFF59926  12                beq.s   loc_FFF59930  ; XREF OUT: 0xFFF59930:loc_FFF59930
  FFF59927  EF61              mov.l   r6, r1
  FFF59929  3924F4            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF5992C  6101              cmp     #0, r1
  FFF5992E  212B              bne.b   loc_FFF59959  ; XREF OUT: 0xFFF59959:loc_FFF59959
loc_FFF59930:
  ; XREF IN: 0xFFF59926(Code_Near_Jump)
  FFF59930  6216              add     #1, r6
  FFF59932  2EE7              bra.b   loc_FFF59919  ; XREF OUT: 0xFFF59919:loc_FFF59919
loc_FFF59934:
  ; XREF IN: 0xFFF59917(Code_Near_Jump), 0xFFF59945(Code_Near_Jump)
  FFF59934  5F66              movu.w  r6, r6
  FFF59936  4796              cmp     r9, r6
  FFF59938  2823              bge.b   loc_FFF5995B  ; XREF OUT: 0xFFF5995B:loc_FFF5995B
  FFF5993A  EF61              mov.l   r6, r1
  FFF5993C  3929F4            bsr.w   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF5993F  6101              cmp     #0, r1
  FFF59941  2118              bne.b   loc_FFF59959  ; XREF OUT: 0xFFF59959:loc_FFF59959
  FFF59943  6216              add     #1, r6
  FFF59945  2EEF              bra.b   loc_FFF59934  ; XREF OUT: 0xFFF59934:loc_FFF59934
loc_FFF59947:
  ; XREF IN: 0xFFF59913(Code_Near_Jump), 0xFFF59957(Code_Near_Jump)
  FFF59947  5F66              movu.w  r6, r6
  FFF59949  4796              cmp     r9, r6
  FFF5994B  2810              bge.b   loc_FFF5995B  ; XREF OUT: 0xFFF5995B:loc_FFF5995B
  FFF5994D  EF61              mov.l   r6, r1
  FFF5994F  39FEF3            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF59952  6101              cmp     #0, r1
  FFF59954  1D                bne.s   loc_FFF59959  ; XREF OUT: 0xFFF59959:loc_FFF59959
  FFF59955  6216              add     #1, r6
  FFF59957  2EF0              bra.b   loc_FFF59947  ; XREF OUT: 0xFFF59947:loc_FFF59947
loc_FFF59959:
  ; XREF IN: 0xFFF59908(Code_Near_Jump), 0xFFF5992E(Code_Near_Jump), 0xFFF59941(Code_Near_Jump), 0xFFF59954(Code_Near_Jump)
  FFF59959  EF68              mov.l   r6, r8
loc_FFF5995B:
  ; XREF IN: 0xFFF59902(Code_Near_Jump), 0xFFF5991D(Code_Near_Jump), 0xFFF59938(Code_Near_Jump), 0xFFF5994B(Code_Near_Jump)
  FFF5995B  5F81              movu.w  r8, r1
  FFF5995D  3F6904            rtsd    #10h, r6-r9
