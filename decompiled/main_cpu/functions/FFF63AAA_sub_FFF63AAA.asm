; ============================================================================
; Function: sub_FFF63AAA
; Address:  0xFFF63AAA - 0xFFF63BCD (size=291 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF63FB1 (sub_FFF63FA0) [Code_Near_Call]
;   <- 0xFFF6403E (sub_FFF64029) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF62578 (sub_FFF62578) [Code_Near_Call]
;   -> 0xFFF622F0 (sub_FFF622F0) [Code_Near_Call]
;   -> 0xFFF62F42 (sub_FFF62F42) [Code_Near_Call]
;   -> 0xFFF643D1 (sub_FFF643D1) [Code_Near_Call]
;   -> 0xFFF62F32 (sub_FFF62F32) [Code_Near_Call]
;   -> 0xFFF62F5B (sub_FFF62F5B) [Code_Near_Call]
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   -> 0xFFF5EB1A (sub_FFF5EB1A) [Code_Near_Call]
; ============================================================================

sub_FFF63AAA:
  ; XREF IN: 0xFFF63FB1(Code_Near_Call), 0xFFF6403E(Code_Near_Call)
  FFF63AAA  6E6A              pushm   r6-r10
  FFF63AAC  720008FF          add     #-0F8h, sp, sp
  FFF63AB0  FBA20D1A0100      mov.l   #byte_11A0D, r10  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF63AB6  58A5              movu.b  [r10], r5
  FFF63AB8  EF39              mov.l   r3, r9
  FFF63ABA  EF27              mov.l   r2, r7
  FFF63ABC  EF18              mov.l   r1, r8
  FFF63ABE  6125              cmp     #2, r5
  FFF63AC0  211C              bne.b   loc_FFF63ADC  ; XREF OUT: 0xFFF63ADC:loc_FFF63ADC
  FFF63AC2  FB32461C0100      mov.l   #byte_11C46, r3  ; XREF OUT: 0x00011C46:byte_11C46
  FFF63AC8  5835              movu.b  [r3], r5
  FFF63ACA  FB22A9170000      mov.l   #byte_17A9, r2  ; XREF OUT: 0x000017A9:byte_17A9
  FFF63AD0  751518            mul     #18h, r5
  FFF63AD3  4B52              add     r5, r2
  FFF63AD5  EF01              mov.l   sp, r1
  FFF63AD7  39A1EA            bsr.w   sub_FFF62578  ; XREF OUT: 0xFFF62578:sub_FFF62578
  FFF63ADA  2E0D              bra.b   loc_FFF63AE7  ; XREF OUT: 0xFFF63AE7:loc_FFF63AE7
loc_FFF63ADC:
  ; XREF IN: 0xFFF63AC0(Code_Near_Jump)
  FFF63ADC  FB22DD160100      mov.l   #byte_116DD, r2  ; XREF OUT: 0x000116DD:byte_116DD
  FFF63AE2  EF01              mov.l   sp, r1
  FFF63AE4  390CE8            bsr.w   sub_FFF622F0  ; XREF OUT: 0xFFF622F0:sub_FFF622F0
loc_FFF63AE7:
  ; XREF IN: 0xFFF63ADA(Code_Near_Jump)
  FFF63AE7  EF16              mov.l   r1, r6
  FFF63AE9  E7013C            mov.l   r1, 0F8h+var_8[sp]
  FFF63AEC  7203F000          add     #0F8h+var_8, sp, r3
  FFF63AF0  EF02              mov.l   sp, r2
  FFF63AF2  EF81              mov.l   r8, r1
  FFF63AF4  394EF4            bsr.w   sub_FFF62F42  ; XREF OUT: 0xFFF62F42:sub_FFF62F42
  FFF63AF7  6101              cmp     #0, r1
  FFF63AF9  3B8F00            bne.w   loc_FFF63B88  ; XREF OUT: 0xFFF63B88:loc_FFF63B88
  FFF63AFC  ED053C            mov.l   0F8h+var_8[sp], r5
  FFF63AFF  4756              cmp     r5, r6
  FFF63B01  2038              beq.b   loc_FFF63B39  ; XREF OUT: 0xFFF63B39:loc_FFF63B39
  FFF63B03  FF0456            sub     r5, r6, r4
  FFF63B06  EC75              mov.l   [r7], r5
  FFF63B08  EF81              mov.l   r8, r1
  FFF63B0A  4345              sub     r4, r5
  FFF63B0C  E375              mov.l   r5, [r7]
  FFF63B0E  EC95              mov.l   [r9], r5
  FFF63B10  4345              sub     r4, r5
  FFF63B12  E395              mov.l   r5, [r9]
  FFF63B14  EC72              mov.l   [r7], r2
  FFF63B16  39BB08            bsr.w   sub_FFF643D1  ; XREF OUT: 0xFFF643D1:sub_FFF643D1
  FFF63B19  6101              cmp     #0, r1
  FFF63B1B  216D              bne.b   loc_FFF63B88  ; XREF OUT: 0xFFF63B88:loc_FFF63B88
  FFF63B1D  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF63B23  EC45              mov.l   [r4], r5
  FFF63B25  EF63              mov.l   r6, r3
  FFF63B27  F954B902          mov.b   #2, 0B9h[r5]
  FFF63B2B  E7063C            mov.l   r6, 0F8h+var_8[sp]
  FFF63B2E  EF02              mov.l   sp, r2
  FFF63B30  EF81              mov.l   r8, r1
  FFF63B32  3900F4            bsr.w   sub_FFF62F32  ; XREF OUT: 0xFFF62F32:sub_FFF62F32
  FFF63B35  6101              cmp     #0, r1
  FFF63B37  2151              bne.b   loc_FFF63B88  ; XREF OUT: 0xFFF63B88:loc_FFF63B88
loc_FFF63B39:
  ; XREF IN: 0xFFF63B01(Code_Near_Jump)
  FFF63B39  EC75              mov.l   [r7], r5
  FFF63B3B  6644              mov.l   #4, r4
  FFF63B3D  0689053C          add     0F8h+var_8[sp].l, r5
  FFF63B41  6085              sub     #8, r5
  FFF63B43  E375              mov.l   r5, [r7]
  FFF63B45  C305              mov.b   r5, 0F8h+var_F8[sp]
  FFF63B47  EC75              mov.l   [r7], r5
  FFF63B49  EF02              mov.l   sp, r2
  FFF63B4B  6885              shlr    #8, r5
  FFF63B4D  800D              mov.b   r5, 0F8h+var_F7[sp]
  FFF63B4F  EC75              mov.l   [r7], r5
  FFF63B51  EF43              mov.l   r4, r3
  FFF63B53  6905              shlr    #10h, r5
  FFF63B55  8085              mov.b   r5, 0F8h+var_F6[sp]
  FFF63B57  EC75              mov.l   [r7], r5
  FFF63B59  EF81              mov.l   r8, r1
  FFF63B5B  6985              shlr    #18h, r5
  FFF63B5D  808D              mov.b   r5, 0F8h+var_F5[sp]
  FFF63B5F  39FCF3            bsr.w   sub_FFF62F5B  ; XREF OUT: 0xFFF62F5B:sub_FFF62F5B
  FFF63B62  6101              cmp     #0, r1
  FFF63B64  2124              bne.b   loc_FFF63B88  ; XREF OUT: 0xFFF63B88:loc_FFF63B88
  FFF63B66  EC95              mov.l   [r9], r5
  FFF63B68  EF02              mov.l   sp, r2
  FFF63B6A  C305              mov.b   r5, 0F8h+var_F8[sp]
  FFF63B6C  EC95              mov.l   [r9], r5
  FFF63B6E  6644              mov.l   #4, r4
  FFF63B70  6885              shlr    #8, r5
  FFF63B72  800D              mov.b   r5, 0F8h+var_F7[sp]
  FFF63B74  EC95              mov.l   [r9], r5
  FFF63B76  754328            mov.l   #28h, r3 ; '('
  FFF63B79  6905              shlr    #10h, r5
  FFF63B7B  8085              mov.b   r5, 0F8h+var_F6[sp]
  FFF63B7D  EC95              mov.l   [r9], r5
  FFF63B7F  EF81              mov.l   r8, r1
  FFF63B81  6985              shlr    #18h, r5
  FFF63B83  808D              mov.b   r5, 0F8h+var_F5[sp]
  FFF63B85  39D6F3            bsr.w   sub_FFF62F5B  ; XREF OUT: 0xFFF62F5B:sub_FFF62F5B
loc_FFF63B88:
  ; XREF IN: 0xFFF63AF9(Code_Near_Jump), 0xFFF63B1B(Code_Near_Jump), 0xFFF63B37(Code_Near_Jump), 0xFFF63B64(Code_Near_Jump)
  FFF63B88  7202F400          add     #0F8h+var_4, sp, r2
  FFF63B8C  EF81              mov.l   r8, r1
  FFF63B8E  39E2EC            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF63B91  58A2              movu.b  [r10], r2
  FFF63B93  EF16              mov.l   r1, r6
  FFF63B95  712500            add     #0, r2, r5
  FFF63B98  14                beq.s   loc_FFF63B9C  ; XREF OUT: 0xFFF63B9C:loc_FFF63B9C
  FFF63B99  6135              cmp     #3, r5
  FFF63B9B  1A                bne.s   loc_FFF63BA5  ; XREF OUT: 0xFFF63BA5:loc_FFF63BA5
loc_FFF63B9C:
  ; XREF IN: 0xFFF63B98(Code_Near_Jump)
  FFF63B9C  ED013D            mov.l   0F8h+var_4[sp], r1
  FFF63B9F  057BAFFF          bsr.a   sub_FFF5EB1A  ; XREF OUT: 0xFFF5EB1A:sub_FFF5EB1A
  FFF63BA3  58A5              movu.b  [r10], r5
loc_FFF63BA5:
  ; XREF IN: 0xFFF63B9B(Code_Near_Jump)
  FFF63BA5  6125              cmp     #2, r5
  FFF63BA7  2121              bne.b   loc_FFF63BC8  ; XREF OUT: 0xFFF63BC8:loc_FFF63BC8
  FFF63BA9  6106              cmp     #0, r6
  FFF63BAB  211D              bne.b   loc_FFF63BC8  ; XREF OUT: 0xFFF63BC8:loc_FFF63BC8
  FFF63BAD  EC94              mov.l   [r9], r4
  FFF63BAF  FB32461C0100      mov.l   #byte_11C46, r3  ; XREF OUT: 0x00011C46:byte_11C46
  FFF63BB5  5833              movu.b  [r3], r3
  FFF63BB7  FD7894803E        divu    #3E80h, r4
  FFF63BBC  FB52BA170000      mov.l   #byte_17BA, r5  ; XREF OUT: 0x000017BA:byte_17BA
  FFF63BC2  751318            mul     #18h, r3
  FFF63BC5  FE0354            mov.b   r4, [r3, r5]
loc_FFF63BC8:
  ; XREF IN: 0xFFF63BA7(Code_Near_Jump), 0xFFF63BAB(Code_Near_Jump)
  FFF63BC8  EF61              mov.l   r6, r1
  FFF63BCA  3F6A43            rtsd    #10Ch, r6-r10
