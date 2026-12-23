; ============================================================================
; Function: sub_FFF33682
; Address:  0xFFF33682 - 0xFFF33A74 (size=1010 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26945 (sub_FFF268D9) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF3360D (sub_FFF3360D) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF57AB7 (sub_FFF57AB7) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF33411 (sub_FFF33411) [Code_Near_Call]
;   -> 0xFFF330C1 (sub_FFF330C1) [Code_Near_Call]
;   -> 0xFFF3314A (sub_FFF3314A) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF33682:
  ; XREF IN: 0xFFF26945(Code_Near_Call)
  FFF33682  6E6B              pushm   r6-r11
  FFF33684  FBF27BAF0000      mov.l   #byte_AF7B, r15  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF3368A  58F5              movu.b  [r15], r5
  FFF3368C  FB823FB40000      mov.l   #byte_B43F, r8  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF33692  6105              cmp     #0, r5
  FFF33694  204C              beq.b   loc_FFF336E0  ; XREF OUT: 0xFFF336E0:loc_FFF336E0
  FFF33696  3977FF            bsr.w   sub_FFF3360D  ; XREF OUT: 0xFFF3360D:sub_FFF3360D
  FFF33699  FB327AAF0000      mov.l   #byte_AF7A, r3  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF3369F  5834              movu.b  [r3], r4
  FFF336A1  714201            add     #1, r4, r2
  FFF336A4  6101              cmp     #0, r1
  FFF336A6  17                beq.s   loc_FFF336AD  ; XREF OUT: 0xFFF336AD:loc_FFF336AD
  FFF336A7  6111              cmp     #1, r1
  FFF336A9  14                beq.s   loc_FFF336AD  ; XREF OUT: 0xFFF336AD:loc_FFF336AD
  FFF336AA  6161              cmp     #6, r1
  FFF336AC  1F                bne.s   loc_FFF336B3  ; XREF OUT: 0xFFF336B3:loc_FFF336B3
loc_FFF336AD:
  ; XREF IN: 0xFFF336A6(Code_Near_Jump), 0xFFF336A9(Code_Near_Jump)
  FFF336AD  6114              cmp     #1, r4
  FFF336AF  2B1C              ble.b   loc_FFF336CB  ; XREF OUT: 0xFFF336CB:loc_FFF336CB
  FFF336B1  2E11              bra.b   loc_FFF336C2  ; XREF OUT: 0xFFF336C2:loc_FFF336C2
loc_FFF336B3:
  ; XREF IN: 0xFFF336AC(Code_Near_Jump)
  FFF336B3  6121              cmp     #2, r1
  FFF336B5  11                beq.s   loc_FFF336BE  ; XREF OUT: 0xFFF336BE:loc_FFF336BE
  FFF336B6  6151              cmp     #5, r1
  FFF336B8  16                beq.s   loc_FFF336BE  ; XREF OUT: 0xFFF336BE:loc_FFF336BE
  FFF336B9  6141              cmp     #4, r1
  FFF336BB  12                beq.s   loc_FFF336C5  ; XREF OUT: 0xFFF336C5:loc_FFF336C5
  FFF336BC  2E0F              bra.b   loc_FFF336CB  ; XREF OUT: 0xFFF336CB:loc_FFF336CB
loc_FFF336BE:
  ; XREF IN: 0xFFF336B5(Code_Near_Jump), 0xFFF336B8(Code_Near_Jump)
  FFF336BE  6124              cmp     #2, r4
  FFF336C0  2B0B              ble.b   loc_FFF336CB  ; XREF OUT: 0xFFF336CB:loc_FFF336CB
loc_FFF336C2:
  ; XREF IN: 0xFFF336B1(Code_Near_Jump)
  FFF336C2  6644              mov.l   #4, r4
  FFF336C4  0F                bra.s   loc_FFF336CB  ; XREF OUT: 0xFFF336CB:loc_FFF336CB
loc_FFF336C5:
  ; XREF IN: 0xFFF336BB(Code_Near_Jump)
  FFF336C5  6114              cmp     #1, r4
  FFF336C7  2B04              ble.b   loc_FFF336CB  ; XREF OUT: 0xFFF336CB:loc_FFF336CB
  FFF336C9  EF24              mov.l   r2, r4
loc_FFF336CB:
  ; XREF IN: 0xFFF336AF(Code_Near_Jump), 0xFFF336BC(Code_Near_Jump), 0xFFF336C0(Code_Near_Jump), 0xFFF336C4(Code_Near_Jump), 0xFFF336C7(Code_Near_Jump)
  FFF336CB  FB3276C9F9FF      mov.l   #unk_FFF9C976, r3  ; XREF OUT: 0xFFF9C976:unk_FFF9C976
  FFF336D1  FEC135            movu.b  [r1, r3], r5
  FFF336D4  FBF27BAF0000      mov.l   #byte_AF7B, r15  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF336DA  6015              sub     #1, r5
  FFF336DC  C3F5              mov.b   r5, [r15]
  FFF336DE  2E0E              bra.b   loc_FFF336EC  ; XREF OUT: 0xFFF336EC:loc_FFF336EC
loc_FFF336E0:
  ; XREF IN: 0xFFF33694(Code_Near_Jump)
  FFF336E0  FB327AAF0000      mov.l   #byte_AF7A, r3  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF336E6  5832              movu.b  [r3], r2
  FFF336E8  6644              mov.l   #4, r4
  FFF336EA  6212              add     #1, r2
loc_FFF336EC:
  ; XREF IN: 0xFFF336DE(Code_Near_Jump)
  FFF336EC  C382              mov.b   r2, [r8]
  FFF336EE  58F3              movu.b  [r15], r3
  FFF336F0  5B44              movu.b  r4, r4
  FFF336F2  6213              add     #1, r3
  FFF336F4  C78301            mov.b   r3, 1[r8]
  FFF336F7  6104              cmp     #0, r4
  FFF336F9  2019              beq.b   loc_FFF33712  ; XREF OUT: 0xFFF33712:loc_FFF33712
  FFF336FB  6114              cmp     #1, r4
  FFF336FD  3AE300            beq.w   loc_FFF337E0  ; XREF OUT: 0xFFF337E0:loc_FFF337E0
  FFF33700  6124              cmp     #2, r4
  FFF33702  3A1A01            beq.w   loc_FFF3381C  ; XREF OUT: 0xFFF3381C:loc_FFF3381C
  FFF33705  6134              cmp     #3, r4
  FFF33707  3A0902            beq.w   loc_FFF33910  ; XREF OUT: 0xFFF33910:loc_FFF33910
  FFF3370A  6144              cmp     #4, r4
  FFF3370C  3A4902            beq.w   loc_FFF33955  ; XREF OUT: 0xFFF33955:loc_FFF33955
  FFF3370F  385A03            bra.w   loc_FFF33A69  ; XREF OUT: 0xFFF33A69:loc_FFF33A69
loc_FFF33712:
  ; XREF IN: 0xFFF336F9(Code_Near_Jump)
  FFF33712  718704            add     #4, r8, r7
  FFF33715  F9840200          mov.b   #0, 2[r8]
  FFF33719  EF71              mov.l   r7, r1
  FFF3371B  66A3              mov.l   #0Ah, r3
  FFF3371D  754220            mov.l   #20h, r2 ; ' '
  FFF33720  7F88              sstr.b
  FFF33722  71860E            add     #0Eh, r8, r6
  FFF33725  EF61              mov.l   r6, r1
  FFF33727  6693              mov.l   #9, r3
  FFF33729  754220            mov.l   #20h, r2 ; ' '
  FFF3372C  7F88              sstr.b
  FFF3372E  718917            add     #17h, r8, r9
  FFF33731  EF91              mov.l   r9, r1
  FFF33733  6653              mov.l   #5, r3
  FFF33735  754220            mov.l   #20h, r2 ; ' '
  FFF33738  7F88              sstr.b
  FFF3373A  718B1C            add     #1Ch, r8, r11
  FFF3373D  EFB1              mov.l   r11, r1
  FFF3373F  66A3              mov.l   #0Ah, r3
  FFF33741  754220            mov.l   #20h, r2 ; ' '
  FFF33744  7F88              sstr.b
  FFF33746  718A26            add     #26h, r8, r10 ; '&'
  FFF33749  EFA1              mov.l   r10, r1
  FFF3374B  6683              mov.l   #8, r3
  FFF3374D  754220            mov.l   #20h, r2 ; ' '
  FFF33750  7F88              sstr.b
  FFF33752  FB22A8210000      mov.l   #byte_21A8, r2  ; XREF OUT: 0x000021A8:byte_21A8
  FFF33758  EF71              mov.l   r7, r1
  FFF3375A  66A3              mov.l   #0Ah, r3
  FFF3375C  391CFA            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF3375F  FB42B3210000      mov.l   #byte_21B3, r4  ; XREF OUT: 0x000021B3:byte_21B3
  FFF33765  EF63              mov.l   r6, r3
  FFF33767  6662              mov.l   #6, r2
loc_FFF33769:
  ; XREF IN: 0xFFF33777(Code_Near_Jump)
  FFF33769  C043              mov.b   [r4], [r3]
  FFF3376B  5845              movu.b  [r4], r5
  FFF3376D  755520            cmp     #20h, r5 ; ' '
  FFF33770  11                beq.s   loc_FFF33779  ; XREF OUT: 0xFFF33779:loc_FFF33779
  FFF33771  6213              add     #1, r3
  FFF33773  6214              add     #1, r4
  FFF33775  6012              sub     #1, r2
  FFF33777  21F2              bne.b   loc_FFF33769  ; XREF OUT: 0xFFF33769:loc_FFF33769
loc_FFF33779:
  ; XREF IN: 0xFFF33770(Code_Near_Jump)
  FFF33779  718415            add     #15h, r8, r4
  FFF3377C  FBF2BA210000      mov.l   #byte_21BA, r15  ; XREF OUT: 0x000021BA:byte_21BA
  FFF33782  D0F4              mov.w   [r15], [r4]
  FFF33784  FB2206220000      mov.l   #byte_2206, r2  ; XREF OUT: 0x00002206:byte_2206
  FFF3378A  EF91              mov.l   r9, r1
  FFF3378C  6653              mov.l   #5, r3
  FFF3378E  39EAF9            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33791  FB22AEEAF9FF      mov.l   #aRx_2, r2; "RX"  ; XREF OUT: 0xFFF9EAAE:aRx_2
  FFF33797  FB12BA210000      mov.l   #byte_21BA, r1  ; XREF OUT: 0x000021BA:byte_21BA
  FFF3379D  6623              mov.l   #2, r3
  FFF3379F  055C7E04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF337A3  6101              cmp     #0, r1
  FFF337A5  1E                bne.s   loc_FFF337AB  ; XREF OUT: 0xFFF337AB:loc_FFF337AB
  FFF337A6  F9840300          mov.b   #0, 3[r8]
  FFF337AA  0D                bra.s   loc_FFF337AF  ; XREF OUT: 0xFFF337AF:loc_FFF337AF
loc_FFF337AB:
  ; XREF IN: 0xFFF337A5(Code_Near_Jump)
  FFF337AB  F9840301          mov.b   #1, 3[r8]
loc_FFF337AF:
  ; XREF IN: 0xFFF337AA(Code_Near_Jump)
  FFF337AF  FB22BD210000      mov.l   #byte_21BD, r2  ; XREF OUT: 0x000021BD:byte_21BD
  FFF337B5  EFB1              mov.l   r11, r1
  FFF337B7  66A3              mov.l   #0Ah, r3
  FFF337B9  39BFF9            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF337BC  F984202F          mov.b   #2Fh, 20h[r8] ; '/'
  FFF337C0  F984232F          mov.b   #2Fh, 23h[r8] ; '/'
  FFF337C4  FB22C8210000      mov.l   #byte_21C8, r2  ; XREF OUT: 0x000021C8:byte_21C8
  FFF337CA  EFA1              mov.l   r10, r1
  FFF337CC  6683              mov.l   #8, r3
  FFF337CE  39AAF9            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF337D1  598526            movu.b  26h[r8], r5
  FFF337D4  61F5              cmp     #0Fh, r5
  FFF337D6  3B9302            bne.w   loc_FFF33A69  ; XREF OUT: 0xFFF33A69:loc_FFF33A69
  FFF337D9  F9842604          mov.b   #4, 26h[r8]
  FFF337DD  388C02            bra.w   loc_FFF33A69  ; XREF OUT: 0xFFF33A69:loc_FFF33A69
loc_FFF337E0:
  ; XREF IN: 0xFFF336FD(Code_Near_Jump)
  FFF337E0  F989010001        mov.w   #100h, 2[r8]
  FFF337E5  718104            add     #4, r8, r1
  FFF337E8  66A3              mov.l   #0Ah, r3
  FFF337EA  754220            mov.l   #20h, r2 ; ' '
  FFF337ED  FB72D1210000      mov.l   #byte_21D1, r7  ; XREF OUT: 0x000021D1:byte_21D1
  FFF337F3  FB62EA210000      mov.l   #byte_21EA, r6  ; XREF OUT: 0x000021EA:byte_21EA
  FFF337F9  7F88              sstr.b
  FFF337FB  71810E            add     #0Eh, r8, r1
  FFF337FE  66B3              mov.l   #0Bh, r3
  FFF33800  754220            mov.l   #20h, r2 ; ' '
  FFF33803  7F88              sstr.b
  FFF33805  718119            add     #19h, r8, r1
  FFF33808  6663              mov.l   #6, r3
  FFF3380A  754220            mov.l   #20h, r2 ; ' '
  FFF3380D  7F88              sstr.b
  FFF3380F  71811F            add     #1Fh, r8, r1
  FFF33812  6683              mov.l   #8, r3
  FFF33814  754220            mov.l   #20h, r2 ; ' '
  FFF33817  7F88              sstr.b
  FFF33819  383001            bra.w   loc_FFF33949  ; XREF OUT: 0xFFF33949:loc_FFF33949
loc_FFF3381C:
  ; XREF IN: 0xFFF33702(Code_Near_Jump)
  FFF3381C  F9840202          mov.b   #2, 2[r8]
  FFF33820  FB22AEEAF9FF      mov.l   #aRx_2, r2; "RX"  ; XREF OUT: 0xFFF9EAAE:aRx_2
  FFF33826  FB12BA210000      mov.l   #byte_21BA, r1  ; XREF OUT: 0x000021BA:byte_21BA
  FFF3382C  6623              mov.l   #2, r3
  FFF3382E  05CD7D04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF33832  6101              cmp     #0, r1
  FFF33834  1E                bne.s   loc_FFF3383A  ; XREF OUT: 0xFFF3383A:loc_FFF3383A
  FFF33835  F9840300          mov.b   #0, 3[r8]
  FFF33839  0D                bra.s   loc_FFF3383E  ; XREF OUT: 0xFFF3383E:loc_FFF3383E
loc_FFF3383A:
  ; XREF IN: 0xFFF33834(Code_Near_Jump)
  FFF3383A  F9840301          mov.b   #1, 3[r8]
loc_FFF3383E:
  ; XREF IN: 0xFFF33839(Code_Near_Jump)
  FFF3383E  718617            add     #17h, r8, r6
  FFF33841  EF61              mov.l   r6, r1
  FFF33843  66D3              mov.l   #0Dh, r3
  FFF33845  754220            mov.l   #20h, r2 ; ' '
  FFF33848  7F88              sstr.b
  FFF3384A  718A05            add     #5, r8, r10
  FFF3384D  EFA1              mov.l   r10, r1
  FFF3384F  754312            mov.l   #12h, r3
  FFF33852  754220            mov.l   #20h, r2 ; ' '
  FFF33855  7F88              sstr.b
  FFF33857  718737            add     #37h, r8, r7 ; '7'
  FFF3385A  EF71              mov.l   r7, r1
  FFF3385C  66D3              mov.l   #0Dh, r3
  FFF3385E  754220            mov.l   #20h, r2 ; ' '
  FFF33861  7F88              sstr.b
  FFF33863  718925            add     #25h, r8, r9 ; '%'
  FFF33866  EF91              mov.l   r9, r1
  FFF33868  754312            mov.l   #12h, r3
  FFF3386B  754220            mov.l   #20h, r2 ; ' '
  FFF3386E  7F88              sstr.b
  FFF33870  EF71              mov.l   r7, r1
  FFF33872  FB22F4210000      mov.l   #byte_21F4, r2  ; XREF OUT: 0x000021F4:byte_21F4
  FFF33878  6693              mov.l   #9, r3
  FFF3387A  7F8F              smovf
  FFF3387C  FB42FD210000      mov.l   #byte_21FD, r4  ; XREF OUT: 0x000021FD:byte_21FD
  FFF33882  5845              movu.b  [r4], r5
  FFF33884  75552F            cmp     #2Fh, r5 ; '/'
  FFF33887  1A                bne.s   loc_FFF33891  ; XREF OUT: 0xFFF33891:loc_FFF33891
  FFF33888  EF42              mov.l   r4, r2
  FFF3388A  EF61              mov.l   r6, r1
  FFF3388C  052B4202          bsr.a   sub_FFF57AB7  ; XREF OUT: 0xFFF57AB7:sub_FFF57AB7
  FFF33890  09                bra.s   loc_FFF33899  ; XREF OUT: 0xFFF33899:loc_FFF33899
loc_FFF33891:
  ; XREF IN: 0xFFF33887(Code_Near_Jump)
  FFF33891  EF61              mov.l   r6, r1
  FFF33893  EF42              mov.l   r4, r2
  FFF33895  6693              mov.l   #9, r3
  FFF33897  7F8F              smovf
loc_FFF33899:
  ; XREF IN: 0xFFF33890(Code_Near_Jump)
  FFF33899  EFA1              mov.l   r10, r1
  FFF3389B  FB2270220000      mov.l   #byte_2270, r2  ; XREF OUT: 0x00002270:byte_2270
  FFF338A1  754310            mov.l   #10h, r3
  FFF338A4  7F8F              smovf
  FFF338A6  EF91              mov.l   r9, r1
  FFF338A8  FB2260220000      mov.l   #byte_2260, r2  ; XREF OUT: 0x00002260:byte_2260
  FFF338AE  754310            mov.l   #10h, r3
  FFF338B1  7F8F              smovf
  FFF338B3  EF61              mov.l   r6, r1
  FFF338B5  66D2              mov.l   #0Dh, r2
  FFF338B7  05B37AFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF338BB  EF12              mov.l   r1, r2
  FFF338BD  EF61              mov.l   r6, r1
  FFF338BF  754414            mov.l   #14h, r4
  FFF338C2  75432D            mov.l   #2Dh, r3 ; '-'
  FFF338C5  058E47FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF338C9  EF71              mov.l   r7, r1
  FFF338CB  66D2              mov.l   #0Dh, r2
  FFF338CD  059D7AFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF338D1  EF12              mov.l   r1, r2
  FFF338D3  EF71              mov.l   r7, r1
  FFF338D5  754414            mov.l   #14h, r4
  FFF338D8  75432D            mov.l   #2Dh, r3 ; '-'
  FFF338DB  057847FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF338DF  EFA1              mov.l   r10, r1
  FFF338E1  754212            mov.l   #12h, r2
  FFF338E4  05867AFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF338E8  EF12              mov.l   r1, r2
  FFF338EA  EFA1              mov.l   r10, r1
  FFF338EC  754414            mov.l   #14h, r4
  FFF338EF  75432D            mov.l   #2Dh, r3 ; '-'
  FFF338F2  056147FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF338F6  EF91              mov.l   r9, r1
  FFF338F8  754212            mov.l   #12h, r2
  FFF338FB  056F7AFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF338FF  EF12              mov.l   r1, r2
  FFF33901  EF91              mov.l   r9, r1
  FFF33903  754414            mov.l   #14h, r4
  FFF33906  75432D            mov.l   #2Dh, r3 ; '-'
  FFF33909  054A47FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3390D  385C01            bra.w   loc_FFF33A69  ; XREF OUT: 0xFFF33A69:loc_FFF33A69
loc_FFF33910:
  ; XREF IN: 0xFFF33707(Code_Near_Jump)
  FFF33910  F989010101        mov.w   #101h, 2[r8]
  FFF33915  718104            add     #4, r8, r1
  FFF33918  66A3              mov.l   #0Ah, r3
  FFF3391A  754220            mov.l   #20h, r2 ; ' '
  FFF3391D  FB720C220000      mov.l   #byte_220C, r7  ; XREF OUT: 0x0000220C:byte_220C
  FFF33923  FB6225220000      mov.l   #byte_2225, r6  ; XREF OUT: 0x00002225:byte_2225
  FFF33929  7F88              sstr.b
  FFF3392B  71810E            add     #0Eh, r8, r1
  FFF3392E  66B3              mov.l   #0Bh, r3
  FFF33930  754220            mov.l   #20h, r2 ; ' '
  FFF33933  7F88              sstr.b
  FFF33935  718119            add     #19h, r8, r1
  FFF33938  6663              mov.l   #6, r3
  FFF3393A  754220            mov.l   #20h, r2 ; ' '
  FFF3393D  7F88              sstr.b
  FFF3393F  71811F            add     #1Fh, r8, r1
  FFF33942  6683              mov.l   #8, r3
  FFF33944  754220            mov.l   #20h, r2 ; ' '
  FFF33947  7F88              sstr.b
loc_FFF33949:
  ; XREF IN: 0xFFF33819(Code_Near_Jump)
  FFF33949  EF81              mov.l   r8, r1
  FFF3394B  EF72              mov.l   r7, r2
  FFF3394D  EF63              mov.l   r6, r3
  FFF3394F  39C2FA            bsr.w   sub_FFF33411  ; XREF OUT: 0xFFF33411:sub_FFF33411
  FFF33952  381701            bra.w   loc_FFF33A69  ; XREF OUT: 0xFFF33A69:loc_FFF33A69
loc_FFF33955:
  ; XREF IN: 0xFFF3370C(Code_Near_Jump)
  FFF33955  718603            add     #3, r8, r6
  FFF33958  F9840203          mov.b   #3, 2[r8]
  FFF3395C  EF61              mov.l   r6, r1
  FFF3395E  754313            mov.l   #13h, r3
  FFF33961  754220            mov.l   #20h, r2 ; ' '
  FFF33964  7F88              sstr.b
  FFF33966  718716            add     #16h, r8, r7
  FFF33969  EF71              mov.l   r7, r1
  FFF3396B  6663              mov.l   #6, r3
  FFF3396D  754220            mov.l   #20h, r2 ; ' '
  FFF33970  7F88              sstr.b
  FFF33972  71891C            add     #1Ch, r8, r9
  FFF33975  EF91              mov.l   r9, r1
  FFF33977  66A3              mov.l   #0Ah, r3
  FFF33979  754220            mov.l   #20h, r2 ; ' '
  FFF3397C  7F88              sstr.b
  FFF3397E  718A26            add     #26h, r8, r10 ; '&'
  FFF33981  EFA1              mov.l   r10, r1
  FFF33983  6683              mov.l   #8, r3
  FFF33985  754220            mov.l   #20h, r2 ; ' '
  FFF33988  7F88              sstr.b
  FFF3398A  FB1230220000      mov.l   #byte_2230, r1  ; XREF OUT: 0x00002230:byte_2230
  FFF33990  6602              mov.l   #0, r2
  FFF33992  FB36FF            mov.l   #-1, r3
  FFF33995  7F80              suntil.b
  FFF33997  FB56FE            mov.l   #-2, r5
  FFF3399A  4335              sub     r3, r5
  FFF3399C  6045              sub     #4, r5
  FFF3399E  5B55              movu.b  r5, r5
  FFF339A0  FD745513          min     #13h, r5
  FFF339A4  EF61              mov.l   r6, r1
  FFF339A6  FB2230220000      mov.l   #byte_2230, r2  ; XREF OUT: 0x00002230:byte_2230
  FFF339AC  5B53              movu.b  r5, r3
  FFF339AE  7F8F              smovf
  FFF339B0  FB42A8210000      mov.l   #byte_21A8, r4  ; XREF OUT: 0x000021A8:byte_21A8
  FFF339B6  ED4228            mov.l   0A0h[r4], r2
  FFF339B9  6606              mov.l   #0, r6
  FFF339BB  68A2              shlr    #0Ah, r2
  FFF339BD  76020004          cmp     #400h, r2
  FFF339C1  2310              bltu.b  loc_FFF339D1  ; XREF OUT: 0xFFF339D1:loc_FFF339D1
  FFF339C3  68A2              shlr    #0Ah, r2
  FFF339C5  6616              mov.l   #1, r6
  FFF339C7  76020004          cmp     #400h, r2
  FFF339CB  2306              bltu.b  loc_FFF339D1  ; XREF OUT: 0xFFF339D1:loc_FFF339D1
  FFF339CD  68A2              shlr    #0Ah, r2
  FFF339CF  6626              mov.l   #2, r6
loc_FFF339D1:
  ; XREF IN: 0xFFF339C1(Code_Near_Jump), 0xFFF339CB(Code_Near_Jump)
  FFF339D1  6102              cmp     #0, r2
  FFF339D3  1B                bne.s   loc_FFF339D6  ; XREF OUT: 0xFFF339D6:loc_FFF339D6
  FFF339D4  6612              mov.l   #1, r2
loc_FFF339D6:
  ; XREF IN: 0xFFF339D3(Code_Near_Jump)
  FFF339D6  EF71              mov.l   r7, r1
  FFF339D8  39E9F6            bsr.w   sub_FFF330C1  ; XREF OUT: 0xFFF330C1:sub_FFF330C1
  FFF339DB  6106              cmp     #0, r6
  FFF339DD  200C              beq.b   loc_FFF339E9  ; XREF OUT: 0xFFF339E9:loc_FFF339E9
  FFF339DF  6116              cmp     #1, r6
  FFF339E1  2012              beq.b   loc_FFF339F3  ; XREF OUT: 0xFFF339F3:loc_FFF339F3
  FFF339E3  6126              cmp     #2, r6
  FFF339E5  2017              beq.b   loc_FFF339FC  ; XREF OUT: 0xFFF339FC:loc_FFF339FC
  FFF339E7  2E1F              bra.b   loc_FFF33A06  ; XREF OUT: 0xFFF33A06:loc_FFF33A06
loc_FFF339E9:
  ; XREF IN: 0xFFF339DD(Code_Near_Jump)
  FFF339E9  4B17              add     r1, r7
  FFF339EB  FB42A4EBF9FF      mov.l   #aKb, r4; "KB"  ; XREF OUT: 0xFFF9EBA4:aKb
  FFF339F1  2E13              bra.b   loc_FFF33A04  ; XREF OUT: 0xFFF33A04:loc_FFF33A04
loc_FFF339F3:
  ; XREF IN: 0xFFF339E1(Code_Near_Jump)
  FFF339F3  4B17              add     r1, r7
  FFF339F5  FB42A7EBF9FF      mov.l   #aMb, r4; "MB"  ; XREF OUT: 0xFFF9EBA7:aMb
  FFF339FB  09                bra.s   loc_FFF33A04  ; XREF OUT: 0xFFF33A04:loc_FFF33A04
loc_FFF339FC:
  ; XREF IN: 0xFFF339E5(Code_Near_Jump)
  FFF339FC  4B17              add     r1, r7
  FFF339FE  FB42AAEBF9FF      mov.l   #aGb, r4; "GB"  ; XREF OUT: 0xFFF9EBAA:aGb
loc_FFF33A04:
  ; XREF IN: 0xFFF339F1(Code_Near_Jump), 0xFFF339FB(Code_Near_Jump)
  FFF33A04  D047              mov.w   [r4], [r7]
loc_FFF33A06:
  ; XREF IN: 0xFFF339E7(Code_Near_Jump)
  FFF33A06  FB429AEBF9FF      mov.l   #unk_FFF9EB9A, r4  ; XREF OUT: 0xFFF9EB9A:unk_FFF9EB9A
  FFF33A0C  D049              mov.w   [r4], [r9]
  FFF33A0E  FB6254220000      mov.l   #byte_2254, r6  ; XREF OUT: 0x00002254:byte_2254
  FFF33A14  B1E2              movu.b  6[r6], r2
  FFF33A16  71811E            add     #1Eh, r8, r1
  FFF33A19  6623              mov.l   #2, r3
  FFF33A1B  392FF7            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33A1E  F984202F          mov.b   #2Fh, 20h[r8] ; '/'
  FFF33A22  B16A              movu.b  5[r6], r2
  FFF33A24  718121            add     #21h, r8, r1 ; '!'
  FFF33A27  6623              mov.l   #2, r3
  FFF33A29  3921F7            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33A2C  F984232F          mov.b   #2Fh, 23h[r8] ; '/'
  FFF33A30  B162              movu.b  4[r6], r2
  FFF33A32  718124            add     #24h, r8, r1 ; '$'
  FFF33A35  6623              mov.l   #2, r3
  FFF33A37  3913F7            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33A3A  B0E2              movu.b  2[r6], r2
  FFF33A3C  EFA1              mov.l   r10, r1
  FFF33A3E  6623              mov.l   #2, r3
  FFF33A40  390AF7            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33A43  598526            movu.b  26h[r8], r5
  FFF33A46  61F5              cmp     #0Fh, r5
  FFF33A48  1D                bne.s   loc_FFF33A4D  ; XREF OUT: 0xFFF33A4D:loc_FFF33A4D
  FFF33A49  F9842604          mov.b   #4, 26h[r8]
loc_FFF33A4D:
  ; XREF IN: 0xFFF33A48(Code_Near_Jump)
  FFF33A4D  F984283A          mov.b   #3Ah, 28h[r8] ; ':'
  FFF33A51  B06A              movu.b  1[r6], r2
  FFF33A53  718129            add     #29h, r8, r1 ; ')'
  FFF33A56  6623              mov.l   #2, r3
  FFF33A58  39F2F6            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
  FFF33A5B  F9842B3A          mov.b   #3Ah, 2Bh[r8] ; ':'
  FFF33A5F  5862              movu.b  [r6], r2
  FFF33A61  71812C            add     #2Ch, r8, r1 ; ','
  FFF33A64  6623              mov.l   #2, r3
  FFF33A66  39E4F6            bsr.w   sub_FFF3314A  ; XREF OUT: 0xFFF3314A:sub_FFF3314A
loc_FFF33A69:
  ; XREF IN: 0xFFF3370F(Code_Near_Jump), 0xFFF337D6(Code_Near_Jump), 0xFFF337DD(Code_Near_Jump), 0xFFF3390D(Code_Near_Jump), 0xFFF33952(Code_Near_Jump)
  FFF33A69  718244            add     #44h, r8, r2 ; 'D'
  FFF33A6C  6621              mov.l   #2, r1
  FFF33A6E  6F6B              popm    r6-r11
  FFF33A70  04AF15FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
