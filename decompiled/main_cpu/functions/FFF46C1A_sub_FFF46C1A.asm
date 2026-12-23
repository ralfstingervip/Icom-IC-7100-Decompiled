; ============================================================================
; Function: sub_FFF46C1A
; Address:  0xFFF46C1A - 0xFFF46DA1 (size=391 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4703C (sub_FFF47001) [Code_Near_Call]
;   <- 0xFFF4AC9D (sub_FFF4AC5D) [Code_Near_Jump]
; ============================================================================

sub_FFF46C1A:
  ; XREF IN: 0xFFF4703C(Code_Near_Call), 0xFFF4AC9D(Code_Near_Jump)
  FFF46C1A  7EA6              push.l  r6
  FFF46C1C  FB62A3E10000      mov.l   #byte_E1A3, r6  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46C22  F461              btst    #1, [r6].b
  FFF46C24  2046              beq.b   loc_FFF46C6A  ; XREF OUT: 0xFFF46C6A:loc_FFF46C6A
  FFF46C26  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF46C2C  F451              btst    #1, [r5].b
  FFF46C2E  213C              bne.b   loc_FFF46C6A  ; XREF OUT: 0xFFF46C6A:loc_FFF46C6A
  FFF46C30  FB523EDD0000      mov.l   #byte_DD3E, r5  ; XREF OUT: 0x0000DD3E:byte_DD3E
  FFF46C36  5853              movu.b  [r5], r3
  FFF46C38  FB4230DD0000      mov.l   #byte_DD30, r4  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF46C3E  C343              mov.b   r3, [r4]
  FFF46C40  FB4237DD0000      mov.l   #byte_DD37, r4  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF46C46  F84400            mov.b   #0, [r4]
  FFF46C49  FB12F0DD0000      mov.l   #byte_DDF0, r1  ; XREF OUT: 0x0000DDF0:byte_DDF0
  FFF46C4F  FB229ADD0000      mov.l   #byte_DD9A, r2  ; XREF OUT: 0x0000DD9A:byte_DD9A
  FFF46C55  7F8F              smovf
  FFF46C57  FB42CEE90000      mov.l   #byte_E9CE, r4  ; XREF OUT: 0x0000E9CE:byte_E9CE
  FFF46C5D  FB52A2E10000      mov.l   #byte_E1A2, r5  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF46C63  F84478            mov.b   #78h, [r4] ; 'x'
  FFF46C66  F054              bset    #4, [r5].b
  FFF46C68  F069              bclr    #1, [r6].b
loc_FFF46C6A:
  ; XREF IN: 0xFFF46C24(Code_Near_Jump), 0xFFF46C2E(Code_Near_Jump)
  FFF46C6A  F462              btst    #2, [r6].b
  FFF46C6C  2046              beq.b   loc_FFF46CB2  ; XREF OUT: 0xFFF46CB2:loc_FFF46CB2
  FFF46C6E  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF46C74  F452              btst    #2, [r5].b
  FFF46C76  213C              bne.b   loc_FFF46CB2  ; XREF OUT: 0xFFF46CB2:loc_FFF46CB2
  FFF46C78  FB523FDD0000      mov.l   #byte_DD3F, r5  ; XREF OUT: 0x0000DD3F:byte_DD3F
  FFF46C7E  5853              movu.b  [r5], r3
  FFF46C80  FB4231DD0000      mov.l   #byte_DD31, r4  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF46C86  C343              mov.b   r3, [r4]
  FFF46C88  FB4238DD0000      mov.l   #byte_DD38, r4  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF46C8E  F84400            mov.b   #0, [r4]
  FFF46C91  FB129CDE0000      mov.l   #byte_DE9C, r1  ; XREF OUT: 0x0000DE9C:byte_DE9C
  FFF46C97  FB2246DE0000      mov.l   #byte_DE46, r2  ; XREF OUT: 0x0000DE46:byte_DE46
  FFF46C9D  7F8F              smovf
  FFF46C9F  FB42CFE90000      mov.l   #byte_E9CF, r4  ; XREF OUT: 0x0000E9CF:byte_E9CF
  FFF46CA5  FB52A2E10000      mov.l   #byte_E1A2, r5  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF46CAB  F84478            mov.b   #78h, [r4] ; 'x'
  FFF46CAE  F055              bset    #5, [r5].b
  FFF46CB0  F06A              bclr    #2, [r6].b
loc_FFF46CB2:
  ; XREF IN: 0xFFF46C6C(Code_Near_Jump), 0xFFF46C76(Code_Near_Jump)
  FFF46CB2  F463              btst    #3, [r6].b
  FFF46CB4  2046              beq.b   loc_FFF46CFA  ; XREF OUT: 0xFFF46CFA:loc_FFF46CFA
  FFF46CB6  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF46CBC  F453              btst    #3, [r5].b
  FFF46CBE  213C              bne.b   loc_FFF46CFA  ; XREF OUT: 0xFFF46CFA:loc_FFF46CFA
  FFF46CC0  FB5240DD0000      mov.l   #byte_DD40, r5  ; XREF OUT: 0x0000DD40:byte_DD40
  FFF46CC6  5853              movu.b  [r5], r3
  FFF46CC8  FB4232DD0000      mov.l   #byte_DD32, r4  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF46CCE  C343              mov.b   r3, [r4]
  FFF46CD0  FB4239DD0000      mov.l   #byte_DD39, r4  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF46CD6  F84400            mov.b   #0, [r4]
  FFF46CD9  FB1248DF0000      mov.l   #byte_DF48, r1  ; XREF OUT: 0x0000DF48:byte_DF48
  FFF46CDF  FB22F2DE0000      mov.l   #byte_DEF2, r2  ; XREF OUT: 0x0000DEF2:byte_DEF2
  FFF46CE5  7F8F              smovf
  FFF46CE7  FB42D0E90000      mov.l   #byte_E9D0, r4  ; XREF OUT: 0x0000E9D0:byte_E9D0
  FFF46CED  FB52A2E10000      mov.l   #byte_E1A2, r5  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF46CF3  F84478            mov.b   #78h, [r4] ; 'x'
  FFF46CF6  F056              bset    #6, [r5].b
  FFF46CF8  F06B              bclr    #3, [r6].b
loc_FFF46CFA:
  ; XREF IN: 0xFFF46CB4(Code_Near_Jump), 0xFFF46CBE(Code_Near_Jump)
  FFF46CFA  F464              btst    #4, [r6].b
  FFF46CFC  3AA200            beq.w   loc_FFF46D9E  ; XREF OUT: 0xFFF46D9E:loc_FFF46D9E
  FFF46CFF  FB52D2380000      mov.l   #byte_38D2, r5  ; XREF OUT: 0x000038D2:byte_38D2
  FFF46D05  F454              btst    #4, [r5].b
  FFF46D07  3B9700            bne.w   loc_FFF46D9E  ; XREF OUT: 0xFFF46D9E:loc_FFF46D9E
  FFF46D0A  FB5241DD0000      mov.l   #byte_DD41, r5  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46D10  5853              movu.b  [r5], r3
  FFF46D12  FB4233DD0000      mov.l   #byte_DD33, r4  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF46D18  C343              mov.b   r3, [r4]
  FFF46D1A  FB423ADD0000      mov.l   #byte_DD3A, r4  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF46D20  F84400            mov.b   #0, [r4]
  FFF46D23  FB12F4DF0000      mov.l   #byte_DFF4, r1  ; XREF OUT: 0x0000DFF4:byte_DFF4
  FFF46D29  FB229EDF0000      mov.l   #byte_DF9E, r2  ; XREF OUT: 0x0000DF9E:byte_DF9E
  FFF46D2F  7F8F              smovf
  FFF46D31  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF46D37  5845              movu.b  [r4], r5
  FFF46D39  6105              cmp     #0, r5
  FFF46D3B  2050              beq.b   loc_FFF46D8B  ; XREF OUT: 0xFFF46D8B:loc_FFF46D8B
  FFF46D3D  FB5242DD0000      mov.l   #byte_DD42, r5  ; XREF OUT: 0x0000DD42:byte_DD42
  FFF46D43  5853              movu.b  [r5], r3
  FFF46D45  FB4234DD0000      mov.l   #byte_DD34, r4  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF46D4B  C343              mov.b   r3, [r4]
  FFF46D4D  FB423BDD0000      mov.l   #byte_DD3B, r4  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF46D53  F84400            mov.b   #0, [r4]
  FFF46D56  FB12A0E00000      mov.l   #byte_E0A0, r1  ; XREF OUT: 0x0000E0A0:byte_E0A0
  FFF46D5C  FB224AE00000      mov.l   #byte_E04A, r2  ; XREF OUT: 0x0000E04A:byte_E04A
  FFF46D62  7F8F              smovf
  FFF46D64  FB5243DD0000      mov.l   #byte_DD43, r5  ; XREF OUT: 0x0000DD43:byte_DD43
  FFF46D6A  5853              movu.b  [r5], r3
  FFF46D6C  FB4235DD0000      mov.l   #byte_DD35, r4  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF46D72  C343              mov.b   r3, [r4]
  FFF46D74  FB423CDD0000      mov.l   #byte_DD3C, r4  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF46D7A  F84400            mov.b   #0, [r4]
  FFF46D7D  FB124CE10000      mov.l   #byte_E14C, r1  ; XREF OUT: 0x0000E14C:byte_E14C
  FFF46D83  FB22F6E00000      mov.l   #byte_E0F6, r2  ; XREF OUT: 0x0000E0F6:byte_E0F6
  FFF46D89  7F8F              smovf
loc_FFF46D8B:
  ; XREF IN: 0xFFF46D3B(Code_Near_Jump)
  FFF46D8B  FB42D1E90000      mov.l   #byte_E9D1, r4  ; XREF OUT: 0x0000E9D1:byte_E9D1
  FFF46D91  FB52A2E10000      mov.l   #byte_E1A2, r5  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF46D97  F84478            mov.b   #78h, [r4] ; 'x'
  FFF46D9A  F057              bset    #7, [r5].b
  FFF46D9C  F06C              bclr    #4, [r6].b
loc_FFF46D9E:
  ; XREF IN: 0xFFF46CFC(Code_Near_Jump), 0xFFF46D07(Code_Near_Jump)
  FFF46D9E  3F6601            rtsd    #4, r6-r6
