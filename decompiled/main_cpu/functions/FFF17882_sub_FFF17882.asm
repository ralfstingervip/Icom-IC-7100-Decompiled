; ============================================================================
; Function: sub_FFF17882
; Address:  0xFFF17882 - 0xFFF17935 (size=179 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1769F (sub_FFF1769D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
;   -> 0xFFF0A053 (sub_FFF0A053) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Jump]
; ============================================================================

sub_FFF17882:
  ; XREF IN: 0xFFF1769F(Code_Near_Call)
  FFF17882  60C0              sub     #0Ch, sp
  FFF17884  FB22B6B50000      mov.l   #byte_B5B6, r2  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1788A  C12004            mov.b   4[r2], 0Ch+var_C[sp]
  FFF1788D  FB3204AB0000      mov.l   #byte_AB04, r3  ; XREF OUT: 0x0000AB04:byte_AB04
  FFF17893  F404              btst    #4, [sp].b
  FFF17895  FCDB42            scgeu.l r4
  FFF17898  F436              btst    #6, [r3].b
  FFF1789A  FCDB52            scgeu.l r5
  FFF1789D  5754              or      r5, r4
  FFF1789F  7C04              btst    #0, r4
  FFF178A1  FCF002            bmgeu   #4, [sp].b
  FFF178A4  F405              btst    #5, [sp].b
  FFF178A6  FCDB42            scgeu.l r4
  FFF178A9  F437              btst    #7, [r3].b
  FFF178AB  FCDB52            scgeu.l r5
  FFF178AE  5754              or      r5, r4
  FFF178B0  7C04              btst    #0, r4
  FFF178B2  FCF402            bmgeu   #5, [sp].b
  FFF178B5  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF178BB  5A455001          movu.b  150h[r4], r5
  FFF178BF  3C0800            mov.b   #0, 0Ch+var_4[sp]
  FFF178C2  C5200304          mov.b   3[r2], 0Ch+var_8[sp]
  FFF178C6  6105              cmp     #0, r5
  FFF178C8  1F                bne.s   loc_FFF178CF  ; XREF OUT: 0xFFF178CF:loc_FFF178CF
  FFF178C9  5805              movu.b  0Ch+var_C[sp], r5
  FFF178CB  64F5              and     #0Fh, r5
  FFF178CD  C305              mov.b   r5, 0Ch+var_C[sp]
loc_FFF178CF:
  ; XREF IN: 0xFFF178C8(Code_Near_Jump)
  FFF178CF  F50504            btst    #5, 0Ch+var_8[sp].b
  FFF178D2  FCDB52            scgeu.l r5
  FFF178D5  F406              btst    #6, [sp].b
  FFF178D7  FCDB42            scgeu.l r4
  FFF178DA  5745              or      r4, r5
  FFF178DC  F404              btst    #4, [sp].b
  FFF178DE  FCDB42            scgeu.l r4
  FFF178E1  5745              or      r4, r5
  FFF178E3  7C05              btst    #0, r5
  FFF178E5  FCFD0208          bmgeu   #7, 0Ch+var_4[sp].b
  FFF178E9  F50404            btst    #4, 0Ch+var_8[sp].b
  FFF178EC  FCDB42            scgeu.l r4
  FFF178EF  F407              btst    #7, [sp].b
  FFF178F1  FCDB52            scgeu.l r5
  FFF178F4  5754              or      r5, r4
  FFF178F6  F405              btst    #5, [sp].b
  FFF178F8  FCDB52            scgeu.l r5
  FFF178FB  5754              or      r5, r4
  FFF178FD  7C04              btst    #0, r4
  FFF178FF  FCF90208          bmgeu   #6, 0Ch+var_4[sp].b
  FFF17903  FB4E02C008        mov.l   #byte_8C002, r4  ; XREF OUT: 0x0008C002:byte_8C002
  FFF17908  F54740            btst    #7, 40h[r4].b
  FFF1790B  FCF50308          bmltu   #5, 0Ch+var_4[sp].b
  FFF1790F  FB52B4A80000      mov.l   #byte_A8B4, r5  ; XREF OUT: 0x0000A8B4:byte_A8B4
  FFF17915  C10508            mov.b   0Ch+var_4[sp], [r5]
  FFF17918  B205              movu.b  0Ch+var_4[sp], r5
  FFF1791A  6105              cmp     #0, r5
  FFF1791C  2016              beq.b   loc_FFF17932  ; XREF OUT: 0xFFF17932:loc_FFF17932
  FFF1791E  391E04            bsr.w   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF17921  393C04            bsr.w   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF17924  052F27FF          bsr.a   sub_FFF0A053  ; XREF OUT: 0xFFF0A053:sub_FFF0A053
  FFF17928  0548E4FE          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
  FFF1792C  62C0              add     #0Ch, sp
  FFF1792E  0458CA00          bra.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
loc_FFF17932:
  ; XREF IN: 0xFFF1791C(Code_Near_Jump)
  FFF17932  62C0              add     #0Ch, sp
  FFF17934  02                rts
