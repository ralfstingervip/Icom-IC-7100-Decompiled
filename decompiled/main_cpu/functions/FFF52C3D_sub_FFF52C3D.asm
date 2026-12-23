; ============================================================================
; Function: sub_FFF52C3D
; Address:  0xFFF52C3D - 0xFFF52CFE (size=193 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5003C (sub_FFF4FF8F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF52934 (sub_FFF52934) [Code_Near_Call]
;   -> 0xFFF52B4F (sub_FFF52B4F) [Code_Near_Call]
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF52C3D:
  ; XREF IN: 0xFFF5003C(Code_Near_Call)
  FFF52C3D  6E67              pushm   r6-r7
  FFF52C3F  7100EC            add     #-14h, sp, sp
  FFF52C42  5B2F              movu.b  r2, r15
  FFF52C44  A083              mov.l   r3, 14h+var_C[sp]
  FFF52C46  A00A              mov.l   r2, 14h+var_10[sp]
  FFF52C48  E301              mov.l   r1, 14h+var_14[sp]
  FFF52C4A  C301              mov.b   r1, 14h+var_14[sp]
  FFF52C4C  C70F04            mov.b   r15, 14h+var_10[sp]
  FFF52C4F  8203              mov.b   r3, 14h+var_C[sp]
  FFF52C51  610F              cmp     #0, r15
  FFF52C53  1E                bne.s   loc_FFF52C59  ; XREF OUT: 0xFFF52C59:loc_FFF52C59
  FFF52C54  6601              mov.l   #0, r1
  FFF52C56  39DEFC            bsr.w   sub_FFF52934  ; XREF OUT: 0xFFF52934:sub_FFF52934
loc_FFF52C59:
  ; XREF IN: 0xFFF52C53(Code_Near_Jump)
  FFF52C59  FB72EC0E0000      mov.l   #byte_EEC, r7  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52C5F  5802              movu.b  14h+var_14[sp], r2
  FFF52C61  B103              movu.b  14h+var_10[sp], r3
  FFF52C63  B204              movu.b  14h+var_C[sp], r4
  FFF52C65  EF71              mov.l   r7, r1
  FFF52C67  39E8FE            bsr.w   sub_FFF52B4F  ; XREF OUT: 0xFFF52B4F:sub_FFF52B4F
  FFF52C6A  FB522C0F0000      mov.l   #byte_F2C, r5  ; XREF OUT: 0x00000F2C:byte_F2C
  FFF52C70  B754              movu.b  1Ch[r5], r4
  FFF52C72  FBF2080F0000      mov.l   #byte_F08, r15  ; XREF OUT: 0x00000F08:byte_F08
  FFF52C78  44F4              cmp     [r15], r4
  FFF52C7A  2074              beq.b   loc_FFF52CEE  ; XREF OUT: 0xFFF52CEE:loc_FFF52CEE
  FFF52C7C  7FB8              clrpsw  i
loc_FFF52C7E:
  ; XREF IN: 0xFFF52C83(Code_Near_Jump)
  FFF52C7E  FD6A05            mvfc    psw, r5
  FFF52C81  7D05              btst    #10h, r5
  FFF52C83  21FB              bne.b   loc_FFF52C7E  ; XREF OUT: 0xFFF52C7E:loc_FFF52C7E
  FFF52C85  FB6E708208        mov.l   #SCI6_BASE, r6  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52C8A  C560020C          mov.b   2[r6], 14h+var_8[sp]
  FFF52C8E  3C6200            mov.b   #0, 2[r6]
  FFF52C91  7FA8              setpsw  i
  FFF52C93  58F2              movu.b  [r15], r2
  FFF52C95  6613              mov.l   #1, r3
  FFF52C97  6661              mov.l   #6, r1
  FFF52C99  05F42EFB          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF52C9D  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF52CA0  7FB8              clrpsw  i
loc_FFF52CA2:
  ; XREF IN: 0xFFF52CA7(Code_Near_Jump)
  FFF52CA2  FD6A05            mvfc    psw, r5
  FFF52CA5  7D05              btst    #10h, r5
  FFF52CA7  21FB              bne.b   loc_FFF52CA2  ; XREF OUT: 0xFFF52CA2:loc_FFF52CA2
  FFF52CA9  FD6A03            mvfc    psw, r3
  FFF52CAC  6605              mov.l   #0, r5
  FFF52CAE  7D03              btst    #10h, r3
  FFF52CB0  13                beq.s   loc_FFF52CB3  ; XREF OUT: 0xFFF52CB3:loc_FFF52CB3
  FFF52CB1  6615              mov.l   #1, r5
loc_FFF52CB3:
  ; XREF IN: 0xFFF52CB0(Code_Near_Jump)
  FFF52CB3  8405              mov.b   r5, 14h+var_4[sp]
  FFF52CB5  7FB8              clrpsw  i
loc_FFF52CB7:
  ; XREF IN: 0xFFF52CBC(Code_Near_Jump)
  FFF52CB7  FD6A05            mvfc    psw, r5
  FFF52CBA  7D05              btst    #10h, r5
  FFF52CBC  21FB              bne.b   loc_FFF52CB7  ; XREF OUT: 0xFFF52CB7:loc_FFF52CB7
  FFF52CBE  B165              movu.b  4[r6], r5
  FFF52CC0  FD74C538          tst     #38h, r5 ; '8'
  FFF52CC4  2012              beq.b   loc_FFF52CD6  ; XREF OUT: 0xFFF52CD6:loc_FFF52CD6
  FFF52CC6  B165              movu.b  4[r6], r5
  FFF52CC8  7625C700          and     #0C7h, r5
  FFF52CCC  8165              mov.b   r5, 4[r6]
loc_FFF52CCE:
  ; XREF IN: 0xFFF52CD4(Code_Near_Jump)
  FFF52CCE  B165              movu.b  4[r6], r5
  FFF52CD0  FD74C538          tst     #38h, r5 ; '8'
  FFF52CD4  21FA              bne.b   loc_FFF52CCE  ; XREF OUT: 0xFFF52CCE:loc_FFF52CCE
loc_FFF52CD6:
  ; XREF IN: 0xFFF52CC4(Code_Near_Jump)
  FFF52CD6  B405              movu.b  14h+var_4[sp], r5
  FFF52CD8  6105              cmp     #0, r5
  FFF52CDA  13                beq.s   loc_FFF52CDD  ; XREF OUT: 0xFFF52CDD:loc_FFF52CDD
  FFF52CDB  7FA8              setpsw  i
loc_FFF52CDD:
  ; XREF IN: 0xFFF52CDA(Code_Near_Jump)
  FFF52CDD  B305              movu.b  14h+var_8[sp], r5
  FFF52CDF  7A35              bclr    #3, r5
  FFF52CE1  80E5              mov.b   r5, 2[r6]
  FFF52CE3  7FA8              setpsw  i
  FFF52CE5  FB422BDD0000      mov.l   #byte_DD2B, r4  ; XREF OUT: 0x0000DD2B:byte_DD2B
  FFF52CEB  F84400            mov.b   #0, [r4]
loc_FFF52CEE:
  ; XREF IN: 0xFFF52C7A(Code_Near_Jump)
  FFF52CEE  EF72              mov.l   r7, r2
  FFF52CF0  FB122C0F0000      mov.l   #byte_F2C, r1  ; XREF OUT: 0x00000F2C:byte_F2C
  FFF52CF6  754320            mov.l   #20h, r3 ; ' '
  FFF52CF9  7F8F              smovf
  FFF52CFB  3F6707            rtsd    #1Ch, r6-r7
