; ============================================================================
; Function: sub_FFF42BFE
; Address:  0xFFF42BFE - 0xFFF42CB5 (size=183 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05359 (sub_FFF05171) [Code_Near_Call]
; ============================================================================

sub_FFF42BFE:
  ; XREF IN: 0xFFF05359(Code_Near_Call)
  FFF42BFE  7100F0            add     #-10h, sp, sp
  FFF42C01  A009              mov.l   r1, 10h+var_C[sp]
  FFF42C03  8101              mov.b   r1, 10h+var_C[sp]
  FFF42C05  EF15              mov.l   r1, r5
  FFF42C07  FB3297DA0000      mov.l   #byte_DA97, r3  ; XREF OUT: 0x0000DA97:byte_DA97
loc_FFF42C0D:
  ; XREF IN: 0xFFF42C0F(Code_Near_Jump)
  FFF42C0D  F437              btst    #7, [r3].b
  FFF42C0F  21FE              bne.b   loc_FFF42C0D  ; XREF OUT: 0xFFF42C0D:loc_FFF42C0D
  FFF42C11  FB12D6DA0000      mov.l   #byte_DAD6, r1  ; XREF OUT: 0x0000DAD6:byte_DAD6
  FFF42C17  711401            add     #1, r1, r4
  FFF42C1A  F014              bset    #4, [r1].b
  FFF42C1C  A084              mov.l   r4, 10h+var_8[sp]
  FFF42C1E  EF5F              mov.l   r5, r15
  FFF42C20  C305              mov.b   r5, 10h+var_10[sp]
  FFF42C22  6602              mov.l   #0, r2
  FFF42C24  2E13              bra.b   loc_FFF42C37  ; XREF OUT: 0xFFF42C37:loc_FFF42C37
loc_FFF42C26:
  ; XREF IN: 0xFFF42C3D(Code_Near_Jump)
  FFF42C26  5BFF              movu.b  r15, r15
  FFF42C28  681F              shlr    #1, r15
  FFF42C2A  F400              btst    #0, [sp].b
  FFF42C2C  FCF043            bmltu   #4, [r4].b
  FFF42C2F  6214              add     #1, r4
  FFF42C31  C30F              mov.b   r15, 10h+var_10[sp]
  FFF42C33  A084              mov.l   r4, 10h+var_8[sp]
  FFF42C35  6212              add     #1, r2
loc_FFF42C37:
  ; XREF IN: 0xFFF42C24(Code_Near_Jump)
  FFF42C37  8302              mov.b   r2, 10h+var_4[sp]
  FFF42C39  5B22              movu.b  r2, r2
  FFF42C3B  6182              cmp     #8, r2
  FFF42C3D  29E9              blt.b   loc_FFF42C26  ; XREF OUT: 0xFFF42C26:loc_FFF42C26
  FFF42C3F  F04C              bclr    #4, [r4].b
  FFF42C41  F037              bset    #7, [r3].b
  FFF42C43  7FB8              clrpsw  i
loc_FFF42C45:
  ; XREF IN: 0xFFF42C4A(Code_Near_Jump)
  FFF42C45  FD6A05            mvfc    psw, r5
  FFF42C48  7D05              btst    #10h, r5
  FFF42C4A  21FB              bne.b   loc_FFF42C45  ; XREF OUT: 0xFFF42C45:loc_FFF42C45
  FFF42C4C  FBFE708108        mov.l   #byte_88170, r15  ; XREF OUT: 0x00088170:byte_88170
  FFF42C51  FB2E808108        mov.l   #byte_88180, r2  ; XREF OUT: 0x00088180:byte_88180
  FFF42C56  FB4E002008        mov.l   #byte_82000, r4  ; XREF OUT: 0x00082000:byte_82000
  FFF42C5B  F0F8              bclr    #0, [r15].b
  FFF42C5D  F12804            bclr    #0, 4[r2].b
  FFF42C60  3D2300            mov.w   #0, 6[r2]
  FFF42C63  F2480704          bclr    #0, 407h[r4].b
  FFF42C67  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF42C6C  715520            add     #20h, r5, r5 ; ' '
  FFF42C6F  E341              mov.l   r1, [r4]
  FFF42C71  A04D              mov.l   r5, 4[r4]
  FFF42C73  FB5E022508        mov.l   #byte_82502, r5  ; XREF OUT: 0x00082502:byte_82502
  FFF42C78  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42C7D  3E420A            mov.l   #0Ah, 8[r4]
  FFF42C80  F15715            bset    #7, 15h[r5].b
  FFF42C83  F050              bset    #0, [r5].b
  FFF42C85  F2400704          bset    #0, 407h[r4].b
  FFF42C89  F1388A            bclr    #0, 8Ah[r3].b
  FFF42C8C  5A345803          movu.b  358h[r3], r4
  FFF42C90  7624F800          and     #0F8h, r4
  FFF42C94  6534              or      #3, r4
  FFF42C96  CB345803          mov.b   r4, 358h[r3]
  FFF42C9A  5A358A01          movu.b  18Ah[r3], r5
  FFF42C9E  7625FC00          and     #0FCh, r5
  FFF42CA2  7815              bset    #1, r5
  FFF42CA4  CB358A01          mov.b   r5, 18Ah[r3]
  FFF42CA8  F2321102          bset    #2, 211h[r3].b
  FFF42CAC  F12004            bset    #0, 4[r2].b
  FFF42CAF  F0F0              bset    #0, [r15].b
  FFF42CB1  7FA8              setpsw  i
  FFF42CB3  6704              rtsd    #4
