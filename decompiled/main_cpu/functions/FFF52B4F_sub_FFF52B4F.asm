; ============================================================================
; Function: sub_FFF52B4F
; Address:  0xFFF52B4F - 0xFFF52C3D (size=238 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52C67 (sub_FFF52C3D) [Code_Near_Call]
;   <- 0xFFF52D28 (sub_FFF52CFE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50546 (sub_FFF50546) [Code_Near_Call]
; ============================================================================

sub_FFF52B4F:
  ; XREF IN: 0xFFF52C67(Code_Near_Call), 0xFFF52D28(Code_Near_Call)
  FFF52B4F  7100D0            add     #-30h, sp, sp
  FFF52B52  5B25              movu.b  r2, r5
  FFF52B54  A28C              mov.l   r4, 30h+var_4[sp]
  FFF52B56  A283              mov.l   r3, 30h+var_8[sp]
  FFF52B58  A20A              mov.l   r2, 30h+var_C[sp]
  FFF52B5A  A201              mov.l   r1, 30h+var_10[sp]
  FFF52B5C  C70224            mov.b   r2, 30h+var_C[sp]
  FFF52B5F  C70328            mov.b   r3, 30h+var_8[sp]
  FFF52B62  C7042C            mov.b   r4, 30h+var_4[sp]
  FFF52B65  6115              cmp     #1, r5
  FFF52B67  17                beq.s   loc_FFF52B6E  ; XREF OUT: 0xFFF52B6E:loc_FFF52B6E
  FFF52B68  6125              cmp     #2, r5
  FFF52B6A  2019              beq.b   loc_FFF52B83  ; XREF OUT: 0xFFF52B83:loc_FFF52B83
  FFF52B6C  2E2C              bra.b   loc_FFF52B98  ; XREF OUT: 0xFFF52B98:loc_FFF52B98
loc_FFF52B6E:
  ; XREF IN: 0xFFF52B67(Code_Near_Jump)
  FFF52B6E  3C0C01            mov.b   #1, 30h+var_24[sp]
  FFF52B71  3E02C8            mov.l   #-38h, 30h+var_28[sp]
  FFF52B74  F802C00D0000      mov.l   #byte_DC0, 30h+var_30[sp]  ; XREF OUT: 0x00000DC0:byte_DC0
  FFF52B7A  F90201BC0D0000    mov.l   #byte_DBC, 30h+var_2C[sp]  ; XREF OUT: 0x00000DBC:byte_DBC
  FFF52B81  2E43              bra.b   loc_FFF52BC4  ; XREF OUT: 0xFFF52BC4:loc_FFF52BC4
loc_FFF52B83:
  ; XREF IN: 0xFFF52B6A(Code_Near_Jump)
  FFF52B83  3C0C02            mov.b   #2, 30h+var_24[sp]
  FFF52B86  3E0246            mov.l   #46h, 30h+var_28[sp] ; 'F'
  FFF52B89  F802940E0000      mov.l   #byte_E94, 30h+var_30[sp]  ; XREF OUT: 0x00000E94:byte_E94
  FFF52B8F  F90201900E0000    mov.l   #byte_E90, 30h+var_2C[sp]  ; XREF OUT: 0x00000E90:byte_E90
  FFF52B96  2E2E              bra.b   loc_FFF52BC4  ; XREF OUT: 0xFFF52BC4:loc_FFF52BC4
loc_FFF52B98:
  ; XREF IN: 0xFFF52B6C(Code_Near_Jump)
  FFF52B98  FB52EC0E0000      mov.l   #byte_EEC, r5  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52B9E  3C0C00            mov.b   #0, 30h+var_24[sp]
  FFF52BA1  4751              cmp     r5, r1
  FFF52BA3  2111              bne.b   loc_FFF52BB4  ; XREF OUT: 0xFFF52BB4:loc_FFF52BB4
  FFF52BA5  F802700F0000      mov.l   #byte_F70, 30h+var_30[sp]  ; XREF OUT: 0x00000F70:byte_F70
  FFF52BAB  F902016C0F0000    mov.l   #byte_F6C, 30h+var_2C[sp]  ; XREF OUT: 0x00000F6C:byte_F6C
  FFF52BB2  2E0F              bra.b   loc_FFF52BC1  ; XREF OUT: 0xFFF52BC1:loc_FFF52BC1
loc_FFF52BB4:
  ; XREF IN: 0xFFF52BA3(Code_Near_Jump)
  FFF52BB4  F802780F0000      mov.l   #byte_F78, 30h+var_30[sp]  ; XREF OUT: 0x00000F78:byte_F78
  FFF52BBA  F90201740F0000    mov.l   #byte_F74, 30h+var_2C[sp]  ; XREF OUT: 0x00000F74:byte_F74
loc_FFF52BC1:
  ; XREF IN: 0xFFF52BB2(Code_Near_Jump)
  FFF52BC1  3E0202            mov.l   #2, 30h+var_28[sp]
loc_FFF52BC4:
  ; XREF IN: 0xFFF52B81(Code_Near_Jump), 0xFFF52B96(Code_Near_Jump)
  FFF52BC4  5B34              movu.b  r3, r4
  FFF52BC6  6114              cmp     #1, r4
  FFF52BC8  17                beq.s   loc_FFF52BCF  ; XREF OUT: 0xFFF52BCF:loc_FFF52BCF
  FFF52BC9  6124              cmp     #2, r4
  FFF52BCB  2020              beq.b   loc_FFF52BEB  ; XREF OUT: 0xFFF52BEB:loc_FFF52BEB
  FFF52BCD  2E4C              bra.b   loc_FFF52C19  ; XREF OUT: 0xFFF52C19:loc_FFF52C19
loc_FFF52BCF:
  ; XREF IN: 0xFFF52BC8(Code_Near_Jump)
  FFF52BCF  3C8901            mov.b   #1, 30h+var_17[sp]
  FFF52BD2  0574D9FF          bsr.a   sub_FFF50546  ; XREF OUT: 0xFFF50546:sub_FFF50546
  FFF52BD6  FB42B80D0000      mov.l   #byte_DB8, r4  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF52BDC  C540D018          mov.b   0D0h[r4], 30h+var_18[sp]
  FFF52BE0  A101              mov.l   r1, 30h+var_20[sp]
  FFF52BE2  F90205B80D0000    mov.l   #byte_DB8, 30h+var_1C[sp]  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF52BE9  2E3A              bra.b   loc_FFF52C23  ; XREF OUT: 0xFFF52C23:loc_FFF52C23
loc_FFF52BEB:
  ; XREF IN: 0xFFF52BCB(Code_Near_Jump)
  FFF52BEB  FB52EC0E0000      mov.l   #byte_EEC, r5  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52BF1  3C8902            mov.b   #2, 30h+var_17[sp]
  FFF52BF4  F90204DC0E0000    mov.l   #byte_EDC, 30h+var_20[sp]  ; XREF OUT: 0x00000EDC:byte_EDC
  FFF52BFB  4751              cmp     r5, r1
  FFF52BFD  19                bne.s   loc_FFF52C06  ; XREF OUT: 0xFFF52C06:loc_FFF52C06
  FFF52BFE  F90205E00E0000    mov.l   #byte_EE0, 30h+var_1C[sp]  ; XREF OUT: 0x00000EE0:byte_EE0
  FFF52C05  08                bra.s   loc_FFF52C0D  ; XREF OUT: 0xFFF52C0D:loc_FFF52C0D
loc_FFF52C06:
  ; XREF IN: 0xFFF52BFD(Code_Near_Jump)
  FFF52C06  F90205E40E0000    mov.l   #byte_EE4, 30h+var_1C[sp]  ; XREF OUT: 0x00000EE4:byte_EE4
loc_FFF52C0D:
  ; XREF IN: 0xFFF52C05(Code_Near_Jump)
  FFF52C0D  FB42DC0E0000      mov.l   #byte_EDC, r4  ; XREF OUT: 0x00000EDC:byte_EDC
  FFF52C13  C5400C18          mov.b   0Ch[r4], 30h+var_18[sp]
  FFF52C17  2E0C              bra.b   loc_FFF52C23  ; XREF OUT: 0xFFF52C23:loc_FFF52C23
loc_FFF52C19:
  ; XREF IN: 0xFFF52BCD(Code_Near_Jump)
  FFF52C19  6605              mov.l   #0, r5
  FFF52C1B  860D              mov.b   r5, 30h+var_17[sp]
  FFF52C1D  8605              mov.b   r5, 30h+var_18[sp]
  FFF52C1F  A105              mov.l   r5, 30h+var_20[sp]
  FFF52C21  A10D              mov.l   r5, 30h+var_1C[sp]
loc_FFF52C23:
  ; XREF IN: 0xFFF52BE9(Code_Near_Jump), 0xFFF52C17(Code_Near_Jump)
  FFF52C23  C5002C1C          mov.b   30h+var_4[sp], 30h+var_14[sp]
  FFF52C27  7FB8              clrpsw  i
loc_FFF52C29:
  ; XREF IN: 0xFFF52C2E(Code_Near_Jump)
  FFF52C29  FD6A05            mvfc    psw, r5
  FFF52C2C  7D05              btst    #10h, r5
  FFF52C2E  21FB              bne.b   loc_FFF52C29  ; XREF OUT: 0xFFF52C29:loc_FFF52C29
  FFF52C30  AA01              mov.l   30h+var_10[sp], r1
  FFF52C32  EF02              mov.l   sp, r2
  FFF52C34  754320            mov.l   #20h, r3 ; ' '
  FFF52C37  7F8F              smovf
  FFF52C39  7FA8              setpsw  i
  FFF52C3B  670C              rtsd    #0Ch
