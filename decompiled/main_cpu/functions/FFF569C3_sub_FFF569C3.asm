; ============================================================================
; Function: sub_FFF569C3
; Address:  0xFFF569C3 - 0xFFF56A6E (size=171 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38AF2 (sub_FFF38AF0) [Code_Near_Jump]
;   <- 0xFFF38B08 (sub_FFF38AF6) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF53BCF (sub_FFF53BCF) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF569C3:
  ; XREF IN: 0xFFF38AF2(Code_Near_Jump), 0xFFF38B08(Code_Near_Call)
  FFF569C3  6E68              pushm   r6-r8
  FFF569C5  7100EC            add     #-14h, sp, sp
  FFF569C8  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF569CE  59456D            movu.b  6Dh[r4], r5
  FFF569D1  5B18              movu.b  r1, r8
  FFF569D3  6617              mov.l   #1, r7
  FFF569D5  6115              cmp     #1, r5
  FFF569D7  16                beq.s   loc_FFF569DD  ; XREF OUT: 0xFFF569DD:loc_FFF569DD
  FFF569D8  6135              cmp     #3, r5
  FFF569DA  10                beq.s   loc_FFF569E2  ; XREF OUT: 0xFFF569E2:loc_FFF569E2
  FFF569DB  2E10              bra.b   loc_FFF569EB  ; XREF OUT: 0xFFF569EB:loc_FFF569EB
loc_FFF569DD:
  ; XREF IN: 0xFFF569D7(Code_Near_Jump)
  FFF569DD  EF01              mov.l   sp, r1
  FFF569DF  6602              mov.l   #0, r2
  FFF569E1  0D                bra.s   loc_FFF569E6  ; XREF OUT: 0xFFF569E6:loc_FFF569E6
loc_FFF569E2:
  ; XREF IN: 0xFFF569DA(Code_Near_Jump)
  FFF569E2  EF01              mov.l   sp, r1
  FFF569E4  6612              mov.l   #1, r2
loc_FFF569E6:
  ; XREF IN: 0xFFF569E1(Code_Near_Jump)
  FFF569E6  391505            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF569E9  2E16              bra.b   loc_FFF569FF  ; XREF OUT: 0xFFF569FF:loc_FFF569FF
loc_FFF569EB:
  ; XREF IN: 0xFFF569DB(Code_Near_Jump)
  FFF569EB  EF52              mov.l   r5, r2
  FFF569ED  6105              cmp     #0, r5
  FFF569EF  11                beq.s   loc_FFF569F8  ; XREF OUT: 0xFFF569F8:loc_FFF569F8
  FFF569F0  6125              cmp     #2, r5
  FFF569F2  1C                bne.s   loc_FFF569F6  ; XREF OUT: 0xFFF569F6:loc_FFF569F6
  FFF569F3  6012              sub     #1, r2
  FFF569F5  0B                bra.s   loc_FFF569F8  ; XREF OUT: 0xFFF569F8:loc_FFF569F8
loc_FFF569F6:
  ; XREF IN: 0xFFF569F2(Code_Near_Jump)
  FFF569F6  6022              sub     #2, r2
loc_FFF569F8:
  ; XREF IN: 0xFFF569EF(Code_Near_Jump), 0xFFF569F5(Code_Near_Jump)
  FFF569F8  EF01              mov.l   sp, r1
  FFF569FA  5B22              movu.b  r2, r2
  FFF569FC  39D404            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
loc_FFF569FF:
  ; XREF IN: 0xFFF569E9(Code_Near_Jump)
  FFF569FF  710108            add     #14h+var_C, sp, r1
  FFF56A02  6683              mov.l   #8, r3
  FFF56A04  754220            mov.l   #20h, r2 ; ' '
  FFF56A07  7F88              sstr.b
  FFF56A09  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56A0F  59416D            movu.b  6Dh[r4], r1
  FFF56A12  397F04            bsr.w   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF56A15  A101              mov.l   r1, 14h+var_4[sp]
  FFF56A17  B406              movu.b  14h+var_4[sp], r6
  FFF56A19  6116              cmp     #1, r6
  FFF56A1B  210D              bne.b   loc_FFF56A28  ; XREF OUT: 0xFFF56A28:loc_FFF56A28
  FFF56A1D  BA0D              movu.w  14h+var_2[sp], r5
  FFF56A1F  710108            add     #14h+var_C, sp, r1
  FFF56A22  5B52              movu.b  r5, r2
  FFF56A24  05114400          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
loc_FFF56A28:
  ; XREF IN: 0xFFF56A1B(Code_Near_Jump)
  FFF56A28  0528D5FF          bsr.a   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF56A2C  6101              cmp     #0, r1
  FFF56A2E  210E              bne.b   loc_FFF56A3C  ; XREF OUT: 0xFFF56A3C:loc_FFF56A3C
  FFF56A30  6108              cmp     #0, r8
  FFF56A32  2023              beq.b   loc_FFF56A55  ; XREF OUT: 0xFFF56A55:loc_FFF56A55
  FFF56A34  6603              mov.l   #0, r3
  FFF56A36  6612              mov.l   #1, r2
  FFF56A38  6631              mov.l   #3, r1
  FFF56A3A  2E17              bra.b   loc_FFF56A51  ; XREF OUT: 0xFFF56A51:loc_FFF56A51
loc_FFF56A3C:
  ; XREF IN: 0xFFF56A2E(Code_Near_Jump)
  FFF56A3C  6116              cmp     #1, r6
  FFF56A3E  211B              bne.b   loc_FFF56A59  ; XREF OUT: 0xFFF56A59:loc_FFF56A59
  FFF56A40  B18D              movu.b  14h+var_D[sp], r5
  FFF56A42  45050F            cmp     14h+var_5[sp], r5
  FFF56A45  2114              bne.b   loc_FFF56A59  ; XREF OUT: 0xFFF56A59:loc_FFF56A59
  FFF56A47  6108              cmp     #0, r8
  FFF56A49  200C              beq.b   loc_FFF56A55  ; XREF OUT: 0xFFF56A55:loc_FFF56A55
  FFF56A4B  6603              mov.l   #0, r3
  FFF56A4D  6612              mov.l   #1, r2
  FFF56A4F  6621              mov.l   #2, r1
loc_FFF56A51:
  ; XREF IN: 0xFFF56A3A(Code_Near_Jump)
  FFF56A51  055DA5FB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF56A55:
  ; XREF IN: 0xFFF56A32(Code_Near_Jump), 0xFFF56A49(Code_Near_Jump)
  FFF56A55  6627              mov.l   #2, r7
  FFF56A57  2E12              bra.b   loc_FFF56A69  ; XREF OUT: 0xFFF56A69:loc_FFF56A69
loc_FFF56A59:
  ; XREF IN: 0xFFF56A3E(Code_Near_Jump), 0xFFF56A45(Code_Near_Jump)
  FFF56A59  6108              cmp     #0, r8
  FFF56A5B  200E              beq.b   loc_FFF56A69  ; XREF OUT: 0xFFF56A69:loc_FFF56A69
  FFF56A5D  EF01              mov.l   sp, r1
  FFF56A5F  6652              mov.l   #5, r2
  FFF56A61  056ED1FF          bsr.a   sub_FFF53BCF  ; XREF OUT: 0xFFF53BCF:sub_FFF53BCF
  FFF56A65  057909FE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF56A69:
  ; XREF IN: 0xFFF56A57(Code_Near_Jump), 0xFFF56A5B(Code_Near_Jump)
  FFF56A69  EF71              mov.l   r7, r1
  FFF56A6B  3F6808            rtsd    #20h, r6-r8
