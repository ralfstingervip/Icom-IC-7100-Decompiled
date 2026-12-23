; ============================================================================
; Function: sub_FFF52CFE
; Address:  0xFFF52CFE - 0xFFF52DB6 (size=184 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50010 (sub_FFF4FF8F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF52AC2 (sub_FFF52AC2) [Code_Near_Call]
;   -> 0xFFF52B4F (sub_FFF52B4F) [Code_Near_Call]
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF52CFE:
  ; XREF IN: 0xFFF50010(Code_Near_Call)
  FFF52CFE  6E67              pushm   r6-r7
  FFF52D00  7100EC            add     #-14h, sp, sp
  FFF52D03  5B2F              movu.b  r2, r15
  FFF52D05  A083              mov.l   r3, 14h+var_C[sp]
  FFF52D07  A00A              mov.l   r2, 14h+var_10[sp]
  FFF52D09  E301              mov.l   r1, 14h+var_14[sp]
  FFF52D0B  C301              mov.b   r1, 14h+var_14[sp]
  FFF52D0D  C70F04            mov.b   r15, 14h+var_10[sp]
  FFF52D10  8203              mov.b   r3, 14h+var_C[sp]
  FFF52D12  610F              cmp     #0, r15
  FFF52D14  1E                bne.s   loc_FFF52D1A  ; XREF OUT: 0xFFF52D1A:loc_FFF52D1A
  FFF52D15  6601              mov.l   #0, r1
  FFF52D17  39ABFD            bsr.w   sub_FFF52AC2  ; XREF OUT: 0xFFF52AC2:sub_FFF52AC2
loc_FFF52D1A:
  ; XREF IN: 0xFFF52D14(Code_Near_Jump)
  FFF52D1A  FB720C0F0000      mov.l   #byte_F0C, r7  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52D20  5802              movu.b  14h+var_14[sp], r2
  FFF52D22  B103              movu.b  14h+var_10[sp], r3
  FFF52D24  B204              movu.b  14h+var_C[sp], r4
  FFF52D26  EF71              mov.l   r7, r1
  FFF52D28  3927FE            bsr.w   sub_FFF52B4F  ; XREF OUT: 0xFFF52B4F:sub_FFF52B4F
  FFF52D2B  FB524C0F0000      mov.l   #byte_F4C, r5  ; XREF OUT: 0x00000F4C:byte_F4C
  FFF52D31  B754              movu.b  1Ch[r5], r4
  FFF52D33  FBF2280F0000      mov.l   #byte_F28, r15  ; XREF OUT: 0x00000F28:byte_F28
  FFF52D39  44F4              cmp     [r15], r4
  FFF52D3B  206B              beq.b   loc_FFF52DA6  ; XREF OUT: 0xFFF52DA6:loc_FFF52DA6
  FFF52D3D  7FB8              clrpsw  i
loc_FFF52D3F:
  ; XREF IN: 0xFFF52D44(Code_Near_Jump)
  FFF52D3F  FD6A05            mvfc    psw, r5
  FFF52D42  7D05              btst    #10h, r5
  FFF52D44  21FB              bne.b   loc_FFF52D3F  ; XREF OUT: 0xFFF52D3F:loc_FFF52D3F
  FFF52D46  FB6E688208        mov.l   #SCI5_BASE, r6  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF52D4B  C560020C          mov.b   2[r6], 14h+var_8[sp]
  FFF52D4F  3C6200            mov.b   #0, 2[r6]
  FFF52D52  7FA8              setpsw  i
  FFF52D54  58F2              movu.b  [r15], r2
  FFF52D56  6613              mov.l   #1, r3
  FFF52D58  6651              mov.l   #5, r1
  FFF52D5A  05332EFB          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF52D5E  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF52D61  7FB8              clrpsw  i
loc_FFF52D63:
  ; XREF IN: 0xFFF52D68(Code_Near_Jump)
  FFF52D63  FD6A05            mvfc    psw, r5
  FFF52D66  7D05              btst    #10h, r5
  FFF52D68  21FB              bne.b   loc_FFF52D63  ; XREF OUT: 0xFFF52D63:loc_FFF52D63
  FFF52D6A  FD6A03            mvfc    psw, r3
  FFF52D6D  6605              mov.l   #0, r5
  FFF52D6F  7D03              btst    #10h, r3
  FFF52D71  13                beq.s   loc_FFF52D74  ; XREF OUT: 0xFFF52D74:loc_FFF52D74
  FFF52D72  6615              mov.l   #1, r5
loc_FFF52D74:
  ; XREF IN: 0xFFF52D71(Code_Near_Jump)
  FFF52D74  8405              mov.b   r5, 14h+var_4[sp]
  FFF52D76  7FB8              clrpsw  i
loc_FFF52D78:
  ; XREF IN: 0xFFF52D7D(Code_Near_Jump)
  FFF52D78  FD6A05            mvfc    psw, r5
  FFF52D7B  7D05              btst    #10h, r5
  FFF52D7D  21FB              bne.b   loc_FFF52D78  ; XREF OUT: 0xFFF52D78:loc_FFF52D78
  FFF52D7F  B165              movu.b  4[r6], r5
  FFF52D81  FD74C538          tst     #38h, r5 ; '8'
  FFF52D85  2012              beq.b   loc_FFF52D97  ; XREF OUT: 0xFFF52D97:loc_FFF52D97
  FFF52D87  B165              movu.b  4[r6], r5
  FFF52D89  7625C700          and     #0C7h, r5
  FFF52D8D  8165              mov.b   r5, 4[r6]
loc_FFF52D8F:
  ; XREF IN: 0xFFF52D95(Code_Near_Jump)
  FFF52D8F  B165              movu.b  4[r6], r5
  FFF52D91  FD74C538          tst     #38h, r5 ; '8'
  FFF52D95  21FA              bne.b   loc_FFF52D8F  ; XREF OUT: 0xFFF52D8F:loc_FFF52D8F
loc_FFF52D97:
  ; XREF IN: 0xFFF52D85(Code_Near_Jump)
  FFF52D97  B405              movu.b  14h+var_4[sp], r5
  FFF52D99  6105              cmp     #0, r5
  FFF52D9B  13                beq.s   loc_FFF52D9E  ; XREF OUT: 0xFFF52D9E:loc_FFF52D9E
  FFF52D9C  7FA8              setpsw  i
loc_FFF52D9E:
  ; XREF IN: 0xFFF52D9B(Code_Near_Jump)
  FFF52D9E  B305              movu.b  14h+var_8[sp], r5
  FFF52DA0  7A35              bclr    #3, r5
  FFF52DA2  80E5              mov.b   r5, 2[r6]
  FFF52DA4  7FA8              setpsw  i
loc_FFF52DA6:
  ; XREF IN: 0xFFF52D3B(Code_Near_Jump)
  FFF52DA6  EF72              mov.l   r7, r2
  FFF52DA8  FB124C0F0000      mov.l   #byte_F4C, r1  ; XREF OUT: 0x00000F4C:byte_F4C
  FFF52DAE  754320            mov.l   #20h, r3 ; ' '
  FFF52DB1  7F8F              smovf
  FFF52DB3  3F6707            rtsd    #1Ch, r6-r7
