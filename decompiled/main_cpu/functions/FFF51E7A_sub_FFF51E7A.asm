; ============================================================================
; Function: sub_FFF51E7A
; Address:  0xFFF51E7A - 0xFFF51FE4 (size=362 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF306E9 (sub_FFF306E7) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2513C (sub_FFF2513C) [Code_Near_Call]
;   -> 0xFFF4C92A (sub_FFF4C92A) [Code_Near_Call]
;   -> 0xFFF54932 (sub_FFF54932) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF51FE4 (sub_FFF51FE4) [Code_Near_Call]
; ============================================================================

sub_FFF51E7A:
  ; XREF IN: 0xFFF306E9(Code_Near_Call)
  FFF51E7A  6E68              pushm   r6-r8
  FFF51E7C  7100E0            add     #-20h, sp, sp
  FFF51E7F  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF51E85  FB227A0D0000      mov.l   #byte_D7A, r2  ; XREF OUT: 0x00000D7A:byte_D7A
  FFF51E8B  754310            mov.l   #10h, r3
  FFF51E8E  7F8F              smovf
  FFF51E90  FB1214090000      mov.l   #byte_914, r1  ; XREF OUT: 0x00000914:byte_914
  FFF51E96  FB228A0D0000      mov.l   #byte_D8A, r2  ; XREF OUT: 0x00000D8A:byte_D8A
  FFF51E9C  6683              mov.l   #8, r3
  FFF51E9E  7F8F              smovf
  FFF51EA0  FB121C090000      mov.l   #byte_91C, r1  ; XREF OUT: 0x0000091C:byte_91C
  FFF51EA6  FB22920D0000      mov.l   #byte_D92, r2  ; XREF OUT: 0x00000D92:byte_D92
  FFF51EAC  6683              mov.l   #8, r3
  FFF51EAE  7F8F              smovf
  FFF51EB0  FB82700D0000      mov.l   #byte_D70, r8  ; XREF OUT: 0x00000D70:byte_D70
  FFF51EB6  EC82              mov.l   [r8], r2
  FFF51EB8  FB7224090000      mov.l   #byte_924, r7  ; XREF OUT: 0x00000924:byte_924
  FFF51EBE  C1873C            mov.b   3Ch[r8], [r7]
  FFF51EC1  6102              cmp     #0, r2
  FFF51EC3  2114              bne.b   loc_FFF51ED7  ; XREF OUT: 0xFFF51ED7:loc_FFF51ED7
  FFF51EC5  FB1225090000      mov.l   #byte_925, r1  ; XREF OUT: 0x00000925:byte_925
  FFF51ECB  66B3              mov.l   #0Bh, r3
  FFF51ECD  754220            mov.l   #20h, r2 ; ' '
  FFF51ED0  7F88              sstr.b
  FFF51ED2  3C7C00            mov.b   #0, 0Ch[r7]
  FFF51ED5  2E24              bra.b   loc_FFF51EF9  ; XREF OUT: 0xFFF51EF9:loc_FFF51EF9
loc_FFF51ED7:
  ; XREF IN: 0xFFF51EC3(Code_Near_Jump)
  FFF51ED7  6040              sub     #4, sp
  FFF51ED9  F80401            mov.b   #1, 24h+var_24[sp]
  FFF51EDC  FB1225090000      mov.l   #byte_925, r1  ; XREF OUT: 0x00000925:byte_925
  FFF51EE2  6614              mov.l   #1, r4
  FFF51EE4  6603              mov.l   #0, r3
  FFF51EE6  055632FD          bsr.a   sub_FFF2513C  ; XREF OUT: 0xFFF2513C:sub_FFF2513C
  FFF51EEA  6240              add     #4, sp
  FFF51EEC  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51EF2  5945B4            movu.b  0B4h[r4], r5
  FFF51EF5  6865              shlr    #6, r5
  FFF51EF7  8375              mov.b   r5, 0Ch[r7]
loc_FFF51EF9:
  ; XREF IN: 0xFFF51ED5(Code_Near_Jump)
  FFF51EF9  598540            movu.b  40h[r8], r5
  FFF51EFC  EF01              mov.l   sp, r1
  FFF51EFE  710204            add     #20h+var_1C, sp, r2
  FFF51F01  6165              cmp     #6, r5
  FFF51F03  18                bne.s   loc_FFF51F0B  ; XREF OUT: 0xFFF51F0B:loc_FFF51F0B
  FFF51F04  6616              mov.l   #1, r6
  FFF51F06  0524AAFF          bsr.a   sub_FFF4C92A  ; XREF OUT: 0xFFF4C92A:sub_FFF4C92A
  FFF51F0A  0F                bra.s   loc_FFF51F11  ; XREF OUT: 0xFFF51F11:loc_FFF51F11
loc_FFF51F0B:
  ; XREF IN: 0xFFF51F03(Code_Near_Jump)
  FFF51F0B  05272A00          bsr.a   sub_FFF54932  ; XREF OUT: 0xFFF54932:sub_FFF54932
  FFF51F0F  EF16              mov.l   r1, r6
loc_FFF51F11:
  ; XREF IN: 0xFFF51F0A(Code_Near_Jump)
  FFF51F11  EC03              mov.l   20h+var_20[sp], r3
  FFF51F13  6103              cmp     #0, r3
  FFF51F15  2111              bne.b   loc_FFF51F26  ; XREF OUT: 0xFFF51F26:loc_FFF51F26
  FFF51F17  B105              movu.b  20h+var_1C[sp], r5
  FFF51F19  3C7D02            mov.b   #2, 0Dh[r7]
  FFF51F1C  7555FF            cmp     #-1, r5
  FFF51F1F  2131              bne.b   loc_FFF51F50  ; XREF OUT: 0xFFF51F50:loc_FFF51F50
  FFF51F21  3C0400            mov.b   #0, 20h+var_1C[sp]
  FFF51F24  2E2C              bra.b   loc_FFF51F50  ; XREF OUT: 0xFFF51F50:loc_FFF51F50
loc_FFF51F26:
  ; XREF IN: 0xFFF51F15(Code_Near_Jump)
  FFF51F26  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51F2C  5945B4            movu.b  0B4h[r4], r5
  FFF51F2F  6DC5              shll    #1Ch, r5
  FFF51F31  69E5              shlr    #1Eh, r5
  FFF51F33  5B54              movu.b  r5, r4
  FFF51F35  6114              cmp     #1, r4
  FFF51F37  2112              bne.b   loc_FFF51F49  ; XREF OUT: 0xFFF51F49:loc_FFF51F49
  FFF51F39  EF35              mov.l   r3, r5
  FFF51F3B  FD749564          divu    #64h, r5 ; 'd'
  FFF51F3F  7605F401          cmp     #1F4h, r5
  FFF51F43  2206              bgeu.b  loc_FFF51F49  ; XREF OUT: 0xFFF51F49:loc_FFF51F49
  FFF51F45  3C7D02            mov.b   #2, 0Dh[r7]
  FFF51F48  08                bra.s   loc_FFF51F50  ; XREF OUT: 0xFFF51F50:loc_FFF51F50
loc_FFF51F49:
  ; XREF IN: 0xFFF51F37(Code_Near_Jump), 0xFFF51F43(Code_Near_Jump)
  FFF51F49  7503FF            cmp     #-1, r3
  FFF51F4C  FCD1710D          scne.b  0Dh[r7]
loc_FFF51F50:
  ; XREF IN: 0xFFF51F1F(Code_Near_Jump), 0xFFF51F24(Code_Near_Jump), 0xFFF51F48(Code_Near_Jump)
  FFF51F50  DD851D            mov.w   3Ah[r8], r5
  FFF51F53  83FE              mov.b   r6, 0Fh[r7]
  FFF51F55  A173              mov.l   r3, 10h[r7]
  FFF51F57  C507040E          mov.b   20h+var_1C[sp], 0Eh[r7]
  FFF51F5B  7605FF7F          cmp     #7FFFh, r5
  FFF51F5F  211E              bne.b   loc_FFF51F7D  ; XREF OUT: 0xFFF51F7D:loc_FFF51F7D
  FFF51F61  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51F67  5945B4            movu.b  0B4h[r4], r5
  FFF51F6A  FD74C50C          tst     #0Ch, r5
  FFF51F6E  210F              bne.b   loc_FFF51F7D  ; XREF OUT: 0xFFF51F7D:loc_FFF51F7D
  FFF51F70  FB5238090000      mov.l   #byte_938, r5  ; XREF OUT: 0x00000938:byte_938
  FFF51F76  F8599999          mov.w   #-6667h, [r5]
  FFF51F7A  3F680B            rtsd    #2Ch, r6-r8 ; ','
loc_FFF51F7D:
  ; XREF IN: 0xFFF51F5F(Code_Near_Jump), 0xFFF51F6E(Code_Near_Jump)
  FFF51F7D  710108            add     #20h+var_18, sp, r1
  FFF51F80  055A76FE          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF51F84  B285              movu.b  20h+var_16[sp], r5
  FFF51F86  C500080A          mov.b   20h+var_18[sp], 20h+var_16[sp]
  FFF51F8A  8205              mov.b   r5, 20h+var_18[sp]
  FFF51F8C  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF51F92  DC55              mov.w   [r5], r5
  FFF51F94  7515FB            mul     #-5, r5
  FFF51F97  6040              sub     #4, sp
  FFF51F99  D305              mov.w   r5, 24h+var_24[sp]
  FFF51F9B  710410            add     #24h+var_14, sp, r4
  FFF51F9E  71030C            add     #24h+var_18, sp, r3
  FFF51FA1  710217            add     #24h+var_D, sp, r2
  FFF51FA4  710114            add     #24h+var_10, sp, r1
  FFF51FA7  0555AC00          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF51FAB  6240              add     #4, sp
  FFF51FAD  DD811D            mov.w   3Ah[r8], r1
  FFF51FB0  7601FF7F          cmp     #7FFFh, r1
  FFF51FB4  1A                bne.s   loc_FFF51FBE  ; XREF OUT: 0xFFF51FBE:loc_FFF51FBE
  FFF51FB5  FB12A60D0000      mov.l   #byte_DA6, r1  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF51FBB  392900            bsr.w   sub_FFF51FE4  ; XREF OUT: 0xFFF51FE4:sub_FFF51FE4
loc_FFF51FBE:
  ; XREF IN: 0xFFF51FB4(Code_Near_Jump)
  FFF51FBE  6040              sub     #4, sp
  FFF51FC0  D301              mov.w   r1, 24h+var_24[sp]
  FFF51FC2  710417            add     #24h+var_D, sp, r4
  FFF51FC5  710314            add     #24h+var_10, sp, r3
  FFF51FC8  71021F            add     #24h+var_5, sp, r2
  FFF51FCB  71011C            add     #24h+var_8, sp, r1
  FFF51FCE  052EAC00          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF51FD2  6240              add     #4, sp
  FFF51FD4  FB5238090000      mov.l   #byte_938, r5  ; XREF OUT: 0x00000938:byte_938
  FFF51FDA  C1051B            mov.b   20h+var_5[sp], [r5]
  FFF51FDD  C5051C01          mov.b   20h+var_4[sp], 1[r5]
  FFF51FE1  3F680B            rtsd    #2Ch, r6-r8
