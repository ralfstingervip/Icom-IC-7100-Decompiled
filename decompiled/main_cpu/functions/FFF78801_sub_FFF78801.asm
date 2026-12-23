; ============================================================================
; Function: sub_FFF78801
; Address:  0xFFF78801 - 0xFFF789CE (size=461 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF75275 (sub_FFF751DB) [Code_Near_Call]
;   <- 0xFFF753AA (sub_FFF7537F) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF77F19 (sub_FFF77F19) [Code_Near_Call]
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF78801:
  ; XREF IN: 0xFFF75275(Code_Near_Call), 0xFFF753AA(Code_Near_Call), 0xFFF87DDC(Data_Offset)
  FFF78801  6E6D              pushm   r6-r13
  FFF78803  7100B8            add     #-48h, sp, sp
  FFF78806  A404              mov.l   r4, 48h+var_8[sp]
  FFF78808  EF3C              mov.l   r3, r12
  FFF7880A  EF1B              mov.l   r1, r11
  FFF7880C  E302              mov.l   r2, 48h+var_48[sp]
  FFF7880E  3E0100            mov.l   #0, 48h+var_44[sp]
  FFF78811  6102              cmp     #0, r2
  FFF78813  2115              bne.b   loc_FFF78828  ; XREF OUT: 0xFFF78828:loc_FFF78828
  FFF78815  EDB504            mov.l   10h[r11], r5
  FFF78818  EF02              mov.l   sp, r2
  FFF7881A  EC54              mov.l   [r5], r4
  FFF7881C  EFB1              mov.l   r11, r1
  FFF7881E  7F14              jsr     r4
  FFF78820  711800            add     #0, r1, r8
  FFF78823  3BA101            bne.w   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
  FFF78826  2E1D              bra.b   loc_FFF78843  ; XREF OUT: 0xFFF78843:loc_FFF78843
loc_FFF78828:
  ; XREF IN: 0xFFF78813(Code_Near_Jump)
  FFF78828  5825              movu.b  [r2], r5
  FFF7882A  6125              cmp     #2, r5
  FFF7882C  10                beq.s   loc_FFF78834  ; XREF OUT: 0xFFF78834:loc_FFF78834
  FFF7882D  FB8AEDB9          mov.l   #-4613h, r8
  FFF78831  389301            bra.w   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF78834:
  ; XREF IN: 0xFFF7882C(Code_Near_Jump)
  FFF78834  EF21              mov.l   r2, r1
  FFF78836  39B1EB            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF78839  EC09              mov.l   48h+var_48[sp], r9
  FFF7883B  ED9502            mov.l   8[r9], r5
  FFF7883E  6215              add     #1, r5
  FFF78840  E79502            mov.l   r5, 8[r9]
loc_FFF78843:
  ; XREF IN: 0xFFF78826(Code_Near_Jump)
  FFF78843  ED0E10            mov.l   48h+var_8[sp], r14
  FFF78846  FB62F4F9F9FF      mov.l   #asc_FFF9F9F4, r6; "."  ; XREF OUT: 0xFFF9F9F4:asc_FFF9F9F4
  FFF7884C  762E0010          and     #1000h, r14
  FFF78850  E70E11            mov.l   r14, 48h+var_4[sp]
  FFF78853  E40001            mov.l   48h+var_48[sp], 48h+var_44[sp]
  FFF78856  FB72F6F9F9FF      mov.l   #asc_FFF9F9F6, r7; ".."  ; XREF OUT: 0xFFF9F9F6:asc_FFF9F9F6
  FFF7885C  ED0D1D            mov.l   48h+arg_8[sp], r13
loc_FFF7885F:
  ; XREF IN: 0xFFF78887(Code_Near_Jump), 0xFFF788A2(Code_Near_Jump), 0xFFF78931(Code_Near_Jump)
  FFF7885F  AE8A              mov.l   48h+arg_0[sp], r2
  FFF78861  754314            mov.l   #14h, r3
  FFF78864  EFC1              mov.l   r12, r1
  FFF78866  ECCA              mov.l   [r12], r10
  FFF78868  39B1F6            bsr.w   sub_FFF77F19  ; XREF OUT: 0xFFF77F19:sub_FFF77F19
  FFF7886B  711800            add     #0, r1, r8
  FFF7886E  2A05              bgt.b   loc_FFF78873  ; XREF OUT: 0xFFF78873:loc_FFF78873
  FFF78870  38C900            bra.w   loc_FFF78939  ; XREF OUT: 0xFFF78939:loc_FFF78939
loc_FFF78873:
  ; XREF IN: 0xFFF7886E(Code_Near_Jump)
  FFF78873  ED0E11            mov.l   48h+var_4[sp], r14
  FFF78876  610E              cmp     #0, r14
  FFF78878  16                beq.s   loc_FFF7887E  ; XREF OUT: 0xFFF7887E:loc_FFF7887E
  FFF78879  6118              cmp     #1, r8
  FFF7887B  3ABE00            beq.w   loc_FFF78939  ; XREF OUT: 0xFFF78939:loc_FFF78939
loc_FFF7887E:
  ; XREF IN: 0xFFF78878(Code_Near_Jump)
  FFF7887E  AE89              mov.l   48h+arg_0[sp], r1
  FFF78880  FB36FF            mov.l   #-1, r3
  FFF78883  EF62              mov.l   r6, r2
  FFF78885  7F83              scmpu
  FFF78887  20D8              beq.b   loc_FFF7885F  ; XREF OUT: 0xFFF7885F:loc_FFF7885F
  FFF78889  AE89              mov.l   48h+arg_0[sp], r1
  FFF7888B  FB36FF            mov.l   #-1, r3
  FFF7888E  EF72              mov.l   r7, r2
  FFF78890  7F83              scmpu
  FFF78892  2117              bne.b   loc_FFF788A9  ; XREF OUT: 0xFFF788A9:loc_FFF788A9
  FFF78894  EC09              mov.l   48h+var_48[sp], r9
  FFF78896  5D9501            movu.w  2[r9], r5
  FFF78899  7C45              btst    #4, r5
  FFF7889B  200E              beq.b   loc_FFF788A9  ; XREF OUT: 0xFFF788A9:loc_FFF788A9
  FFF7889D  EDB50D            mov.l   34h[r11], r5
  FFF788A0  6105              cmp     #0, r5
  FFF788A2  20BD              beq.b   loc_FFF7885F  ; XREF OUT: 0xFFF7885F:loc_FFF7885F
  FFF788A4  E3CA              mov.l   r10, [r12]
  FFF788A6  388E00            bra.w   loc_FFF78934  ; XREF OUT: 0xFFF78934:loc_FFF78934
loc_FFF788A9:
  ; XREF IN: 0xFFF78892(Code_Near_Jump), 0xFFF7889B(Code_Near_Jump)
  FFF788A9  EC01              mov.l   48h+var_48[sp], r1
  FFF788AB  393CF6            bsr.w   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF788AE  6118              cmp     #1, r8
  FFF788B0  210C              bne.b   loc_FFF788BC  ; XREF OUT: 0xFFF788BC:loc_FFF788BC
  FFF788B2  EDB504            mov.l   10h[r11], r5
  FFF788B5  ED5F0E            mov.l   38h[r5], r15
  FFF788B8  7EAD              push.l  r13
  FFF788BA  2E3B              bra.b   loc_FFF788F5  ; XREF OUT: 0xFFF788F5:loc_FFF788F5
loc_FFF788BC:
  ; XREF IN: 0xFFF788B0(Code_Near_Jump)
  FFF788BC  710108            add     #48h+var_40, sp, r1
  FFF788BF  754338            mov.l   #38h, r3 ; '8'
  FFF788C2  6602              mov.l   #0, r2
  FFF788C4  7F88              sstr.b
  FFF788C6  710E08            add     #48h+var_40, sp, r14
  FFF788C9  E5D00507          mov.l   14h[r13], 48h+var_2C[sp]
  FFF788CD  E5D00709          mov.l   1Ch[r13], 48h+var_24[sp]
  FFF788D1  E5D00608          mov.l   18h[r13], 48h+var_28[sp]
  FFF788D5  E5D0080A          mov.l   20h[r13], 48h+var_20[sp]
  FFF788D9  E5D0090B          mov.l   24h[r13], 48h+var_1C[sp]
  FFF788DD  E5D00A0C          mov.l   28h[r13], 48h+var_18[sp]
  FFF788E1  E5D00B0D          mov.l   2Ch[r13], 48h+var_14[sp]
  FFF788E5  E5D00C0E          mov.l   30h[r13], 48h+var_10[sp]
  FFF788E9  E5D00D0F          mov.l   34h[r13], 48h+var_C[sp]
  FFF788ED  EDB504            mov.l   10h[r11], r5
  FFF788F0  ED5F0E            mov.l   38h[r5], r15
  FFF788F3  7EAE              push.l  r14
loc_FFF788F5:
  ; XREF IN: 0xFFF788BA(Code_Near_Jump)
  FFF788F5  660E              mov.l   #0, r14
  FFF788F7  7EAE              push.l  r14
  FFF788F9  7EAE              push.l  r14
  FFF788FB  A889              mov.l   54h+var_48[sp], r1
  FFF788FD  AF82              mov.l   54h+arg_0[sp], r2
  FFF788FF  EFE3              mov.l   r14, r3
  FFF78901  710410            add     #54h+var_44, sp, r4
  FFF78904  7F1F              jsr     r15
  FFF78906  62C0              add     #0Ch, sp
  FFF78908  6101              cmp     #0, r1
  FFF7890A  15                beq.s   loc_FFF7890F  ; XREF OUT: 0xFFF7890F:loc_FFF7890F
  FFF7890B  EF18              mov.l   r1, r8
  FFF7890D  2E2C              bra.b   loc_FFF78939  ; XREF OUT: 0xFFF78939:loc_FFF78939
loc_FFF7890F:
  ; XREF IN: 0xFFF7890A(Code_Near_Jump)
  FFF7890F  A80C              mov.l   48h+var_44[sp], r4
  FFF78911  B84D              movu.w  2[r4], r5
  FFF78913  7C55              btst    #5, r5
  FFF78915  211F              bne.b   loc_FFF78934  ; XREF OUT: 0xFFF78934:loc_FFF78934
  FFF78917  6118              cmp     #1, r8
  FFF78919  2020              beq.b   loc_FFF78939  ; XREF OUT: 0xFFF78939:loc_FFF78939
  FFF7891B  E304              mov.l   r4, 48h+var_48[sp]
  FFF7891D  5845              movu.b  [r4], r5
  FFF7891F  FB8AF3B9          mov.l   #-460Dh, r8
  FFF78923  6125              cmp     #2, r5
  FFF78925  2123              bne.b   loc_FFF78948  ; XREF OUT: 0xFFF78948:loc_FFF78948
  FFF78927  A84D              mov.l   4[r4], r5
  FFF78929  FB8AF9B9          mov.l   #-4607h, r8
  FFF7892D  7C65              btst    #6, r5
  FFF7892F  2019              beq.b   loc_FFF78948  ; XREF OUT: 0xFFF78948:loc_FFF78948
  FFF78931  382EFF            bra.w   loc_FFF7885F  ; XREF OUT: 0xFFF7885F:loc_FFF7885F
loc_FFF78934:
  ; XREF IN: 0xFFF788A6(Code_Near_Jump), 0xFFF78915(Code_Near_Jump)
  FFF78934  6628              mov.l   #2, r8
  FFF78936  388E00            bra.w   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF78939:
  ; XREF IN: 0xFFF78870(Code_Near_Jump), 0xFFF7887B(Code_Near_Jump), 0xFFF7890D(Code_Near_Jump), 0xFFF78919(Code_Near_Jump)
  FFF78939  6108              cmp     #0, r8
  FFF7893B  2019              beq.b   loc_FFF78954  ; XREF OUT: 0xFFF78954:loc_FFF78954
  FFF7893D  6118              cmp     #1, r8
  FFF7893F  2015              beq.b   loc_FFF78954  ; XREF OUT: 0xFFF78954:loc_FFF78954
  FFF78941  6108              cmp     #0, r8
  FFF78943  2905              blt.b   loc_FFF78948  ; XREF OUT: 0xFFF78948:loc_FFF78948
  FFF78945  387F00            bra.w   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF78948:
  ; XREF IN: 0xFFF78925(Code_Near_Jump), 0xFFF7892F(Code_Near_Jump), 0xFFF78943(Code_Near_Jump)
  FFF78948  EC01              mov.l   48h+var_48[sp], r1
  FFF7894A  3E0100            mov.l   #0, 48h+var_44[sp]
  FFF7894D  6622              mov.l   #2, r2
  FFF7894F  39D9EC            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF78952  2E72              bra.b   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF78954:
  ; XREF IN: 0xFFF7893B(Code_Near_Jump), 0xFFF7893F(Code_Near_Jump)
  FFF78954  ED0E10            mov.l   48h+var_8[sp], r14
  FFF78957  7C1E              btst    #1, r14
  FFF78959  2029              beq.b   loc_FFF78982  ; XREF OUT: 0xFFF78982:loc_FFF78982
  FFF7895B  A80C              mov.l   48h+var_44[sp], r4
  FFF7895D  A84D              mov.l   4[r4], r5
  FFF7895F  7C75              btst    #7, r5
  FFF78961  203D              beq.b   loc_FFF7899E  ; XREF OUT: 0xFFF7899E:loc_FFF7899E
  FFF78963  5DB502            movu.w  4[r11], r5
  FFF78966  7C05              btst    #0, r5
  FFF78968  2136              bne.b   loc_FFF7899E  ; XREF OUT: 0xFFF7899E:loc_FFF7899E
  FFF7896A  5845              movu.b  [r4], r5
  FFF7896C  6125              cmp     #2, r5
  FFF7896E  18                bne.s   loc_FFF78976  ; XREF OUT: 0xFFF78976:loc_FFF78976
  FFF7896F  ED0E11            mov.l   48h+var_4[sp], r14
  FFF78972  610E              cmp     #0, r14
  FFF78974  202A              beq.b   loc_FFF7899E  ; XREF OUT: 0xFFF7899E:loc_FFF7899E
loc_FFF78976:
  ; XREF IN: 0xFFF7896E(Code_Near_Jump)
  FFF78976  B84D              movu.w  2[r4], r5
  FFF78978  7C65              btst    #6, r5
  FFF7897A  10                beq.s   loc_FFF78982  ; XREF OUT: 0xFFF78982:loc_FFF78982
  FFF7897B  ED0E11            mov.l   48h+var_4[sp], r14
  FFF7897E  610E              cmp     #0, r14
  FFF78980  201E              beq.b   loc_FFF7899E  ; XREF OUT: 0xFFF7899E:loc_FFF7899E
loc_FFF78982:
  ; XREF IN: 0xFFF78959(Code_Near_Jump), 0xFFF7897A(Code_Near_Jump)
  FFF78982  ED0E10            mov.l   48h+var_8[sp], r14
  FFF78985  7C2E              btst    #2, r14
  FFF78987  11                beq.s   loc_FFF78990  ; XREF OUT: 0xFFF78990:loc_FFF78990
  FFF78988  A80C              mov.l   48h+var_44[sp], r4
  FFF7898A  A84D              mov.l   4[r4], r5
  FFF7898C  7C85              btst    #8, r5
  FFF7898E  2010              beq.b   loc_FFF7899E  ; XREF OUT: 0xFFF7899E:loc_FFF7899E
loc_FFF78990:
  ; XREF IN: 0xFFF78987(Code_Near_Jump)
  FFF78990  ED0E10            mov.l   48h+var_8[sp], r14
  FFF78993  7C0E              btst    #0, r14
  FFF78995  200F              beq.b   loc_FFF789A4  ; XREF OUT: 0xFFF789A4:loc_FFF789A4
  FFF78997  A80C              mov.l   48h+var_44[sp], r4
  FFF78999  A84D              mov.l   4[r4], r5
  FFF7899B  7C65              btst    #6, r5
  FFF7899D  1F                bne.s   loc_FFF789A4  ; XREF OUT: 0xFFF789A4:loc_FFF789A4
loc_FFF7899E:
  ; XREF IN: 0xFFF78961(Code_Near_Jump), 0xFFF78968(Code_Near_Jump), 0xFFF78974(Code_Near_Jump), 0xFFF78980(Code_Near_Jump), 0xFFF7898E(Code_Near_Jump)
  FFF7899E  FB8AF9B9          mov.l   #-4607h, r8
  FFF789A2  2E15              bra.b   loc_FFF789B7  ; XREF OUT: 0xFFF789B7:loc_FFF789B7
loc_FFF789A4:
  ; XREF IN: 0xFFF78995(Code_Near_Jump), 0xFFF7899D(Code_Near_Jump)
  FFF789A4  6108              cmp     #0, r8
  FFF789A6  211C              bne.b   loc_FFF789C2  ; XREF OUT: 0xFFF789C2:loc_FFF789C2
  FFF789A8  ED0E11            mov.l   48h+var_4[sp], r14
  FFF789AB  610E              cmp     #0, r14
  FFF789AD  16                beq.s   loc_FFF789B3  ; XREF OUT: 0xFFF789B3:loc_FFF789B3
  FFF789AE  FB8AF5B9          mov.l   #-460Bh, r8
  FFF789B2  0D                bra.s   loc_FFF789B7  ; XREF OUT: 0xFFF789B7:loc_FFF789B7
loc_FFF789B3:
  ; XREF IN: 0xFFF789AD(Code_Near_Jump)
  FFF789B3  6108              cmp     #0, r8
  FFF789B5  200F              beq.b   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF789B7:
  ; XREF IN: 0xFFF789A2(Code_Near_Jump), 0xFFF789B2(Code_Near_Jump)
  FFF789B7  A809              mov.l   48h+var_44[sp], r1
  FFF789B9  6622              mov.l   #2, r2
  FFF789BB  396DEC            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF789BE  3E0100            mov.l   #0, 48h+var_44[sp]
  FFF789C1  0B                bra.s   locret_FFF789C4  ; XREF OUT: 0xFFF789C4:locret_FFF789C4
loc_FFF789C2:
  ; XREF IN: 0xFFF789A6(Code_Near_Jump)
  FFF789C2  6608              mov.l   #0, r8
locret_FFF789C4:
  ; XREF IN: 0xFFF78823(Code_Near_Jump), 0xFFF78831(Code_Near_Jump), 0xFFF78936(Code_Near_Jump), 0xFFF78945(Code_Near_Jump), 0xFFF78952(Code_Near_Jump), 0xFFF789B5(Code_Near_Jump), 0xFFF789C1(Code_Near_Jump)
  FFF789C4  AF05              mov.l   48h+arg_4[sp], r5
  FFF789C6  EF81              mov.l   r8, r1
  FFF789C8  E10501            mov.l   48h+var_44[sp], [r5]
  FFF789CB  3F6D1A            rtsd    #68h, r6-r13
