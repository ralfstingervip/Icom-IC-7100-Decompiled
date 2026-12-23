; ============================================================================
; Function: sub_FFF076D6
; Address:  0xFFF076D6 - 0xFFF07836 (size=352 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF089DA (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF089E8 (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF08AD0 (sub_FFF08AAF) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF07324 (sub_FFF07324) [Code_Near_Call]
;   -> 0xFFF075FF (sub_FFF075FF) [Code_Near_Call]
;   -> 0xFFF07671 (sub_FFF07671) [Code_Near_Call]
;   -> 0xFFF0744C (sub_FFF0744C) [Code_Near_Call]
;   -> 0xFFF0749A (sub_FFF0749A) [Code_Near_Call]
;   -> 0xFFF07504 (sub_FFF07504) [Code_Near_Call]
;   -> 0xFFF0752D (sub_FFF0752D) [Code_Near_Call]
;   -> 0xFFF07582 (sub_FFF07582) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF076D6:
  ; XREF IN: 0xFFF089DA(Code_Near_Call), 0xFFF089E8(Code_Near_Call), 0xFFF08AD0(Code_Near_Call)
  FFF076D6  6E68              pushm   r6-r8
  FFF076D8  7100D0            add     #-30h, sp, sp
  FFF076DB  EF16              mov.l   r1, r6
  FFF076DD  EF27              mov.l   r2, r7
  FFF076DF  710104            add     #30h+var_2C, sp, r1
  FFF076E2  6653              mov.l   #5, r3
  FFF076E4  EF62              mov.l   r6, r2
  FFF076E6  05083501          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF076EA  EF01              mov.l   sp, r1
  FFF076EC  3938FC            bsr.w   sub_FFF07324  ; XREF OUT: 0xFFF07324:sub_FFF07324
  FFF076EF  6618              mov.l   #1, r8
  FFF076F1  6101              cmp     #0, r1
  FFF076F3  3A3E01            beq.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF076F6  E371              mov.l   r1, [r7]
  FFF076F8  716105            add     #5, r6, r1
  FFF076FB  710F08            add     #30h+var_28, sp, r15
  FFF076FE  3901FF            bsr.w   sub_FFF075FF  ; XREF OUT: 0xFFF075FF:sub_FFF075FF
  FFF07701  B205              movu.b  30h+var_28[sp], r5
  FFF07703  6105              cmp     #0, r5
  FFF07705  3B2C01            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF07708  C5070904          mov.b   30h+var_27[sp], 4[r7]
  FFF0770C  3C7500            mov.b   #0, 5[r7]
  FFF0770F  716107            add     #7, r6, r1
  FFF07712  710F0C            add     #30h+var_24, sp, r15
  FFF07715  395CFF            bsr.w   sub_FFF07671  ; XREF OUT: 0xFFF07671:sub_FFF07671
  FFF07718  B305              movu.b  30h+var_24[sp], r5
  FFF0771A  6105              cmp     #0, r5
  FFF0771C  3B1501            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF0771F  F5000D            btst    #0, 30h+var_23[sp].b
  FFF07722  FCFD7205          bmgeu   #7, 5[r7].b
  FFF07726  B383              movu.b  30h+var_22[sp], r3
  FFF07728  B17C              movu.b  5[r7], r4
  FFF0772A  6433              and     #3, r3
  FFF0772C  7624F900          and     #0F9h, r4
  FFF07730  6C13              shll    #1, r3
  FFF07732  5734              or      r3, r4
  FFF07734  B38B              movu.b  30h+var_21[sp], r3
  FFF07736  76249F00          and     #9Fh, r4
  FFF0773A  6433              and     #3, r3
  FFF0773C  6C53              shll    #5, r3
  FFF0773E  5734              or      r3, r4
  FFF07740  B403              movu.b  30h+var_20[sp], r3
  FFF07742  7624E700          and     #0E7h, r4
  FFF07746  6433              and     #3, r3
  FFF07748  6C33              shll    #3, r3
  FFF0774A  5734              or      r3, r4
  FFF0774C  817C              mov.b   r4, 5[r7]
  FFF0774E  71610A            add     #0Ah, r6, r1
  FFF07751  710F14            add     #30h+var_1C, sp, r15
  FFF07754  39F8FC            bsr.w   sub_FFF0744C  ; XREF OUT: 0xFFF0744C:sub_FFF0744C
  FFF07757  B505              movu.b  30h+var_1C[sp], r5
  FFF07759  6105              cmp     #0, r5
  FFF0775B  3BD600            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF0775E  C5071507          mov.b   30h+var_1B[sp], 7[r7]
  FFF07762  71610D            add     #0Dh, r6, r1
  FFF07765  710F14            add     #30h+var_1C, sp, r15
  FFF07768  39E4FC            bsr.w   sub_FFF0744C  ; XREF OUT: 0xFFF0744C:sub_FFF0744C
  FFF0776B  B505              movu.b  30h+var_1C[sp], r5
  FFF0776D  6105              cmp     #0, r5
  FFF0776F  3BC200            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF07772  C5071508          mov.b   30h+var_1B[sp], 8[r7]
  FFF07776  716110            add     #10h, r6, r1
  FFF07779  3921FD            bsr.w   sub_FFF0749A  ; XREF OUT: 0xFFF0749A:sub_FFF0749A
  FFF0777C  A181              mov.l   r1, 30h+var_18[sp]
  FFF0777E  B605              movu.b  30h+var_18[sp], r5
  FFF07780  6105              cmp     #0, r5
  FFF07782  3BAF00            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF07785  C5071909          mov.b   30h+var_17[sp], 9[r7]
  FFF07789  F5001A            btst    #0, 30h+var_16[sp].b
  FFF0778C  FCFD7206          bmgeu   #7, 6[r7].b
  FFF07790  F5001B            btst    #0, 30h+var_15[sp].b
  FFF07793  FCE17205          bmgeu   #0, 5[r7].b
  FFF07797  716113            add     #13h, r6, r1
  FFF0779A  710F1C            add     #30h+var_14, sp, r15
  FFF0779D  3967FD            bsr.w   sub_FFF07504  ; XREF OUT: 0xFFF07504:sub_FFF07504
  FFF077A0  B705              movu.b  30h+var_14[sp], r5
  FFF077A2  6105              cmp     #0, r5
  FFF077A4  3B8D00            bne.w   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF077A7  C5071D0E          mov.b   30h+var_13[sp], 0Eh[r7]
  FFF077AB  716114            add     #14h, r6, r1
  FFF077AE  397FFD            bsr.w   sub_FFF0752D  ; XREF OUT: 0xFFF0752D:sub_FFF0752D
  FFF077B1  A201              mov.l   r1, 30h+var_10[sp]
  FFF077B3  590520            movu.b  30h+var_10[sp], r5
  FFF077B6  A20A              mov.l   r2, 30h+var_C[sp]
  FFF077B8  6105              cmp     #0, r5
  FFF077BA  2177              bne.b   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF077BC  71750A            add     #0Ah, r7, r5
  FFF077BF  E10509            mov.l   30h+var_C[sp], [r5]
  FFF077C2  716117            add     #17h, r6, r1
  FFF077C5  39BDFD            bsr.w   sub_FFF07582  ; XREF OUT: 0xFFF07582:sub_FFF07582
  FFF077C8  A281              mov.l   r1, 30h+var_8[sp]
  FFF077CA  590528            movu.b  30h+var_8[sp], r5
  FFF077CD  A28A              mov.l   r2, 30h+var_4[sp]
  FFF077CF  6105              cmp     #0, r5
  FFF077D1  2160              bne.b   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF077D3  71710F            add     #0Fh, r7, r1
  FFF077D6  710229            add     #30h+var_7, sp, r2
  FFF077D9  6673              mov.l   #7, r3
  FFF077DB  7F8F              smovf
  FFF077DD  71611F            add     #1Fh, r6, r1
  FFF077E0  39A2FD            bsr.w   sub_FFF07582  ; XREF OUT: 0xFFF07582:sub_FFF07582
  FFF077E3  A281              mov.l   r1, 30h+var_8[sp]
  FFF077E5  590528            movu.b  30h+var_8[sp], r5
  FFF077E8  A28A              mov.l   r2, 30h+var_4[sp]
  FFF077EA  6105              cmp     #0, r5
  FFF077EC  2145              bne.b   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF077EE  717116            add     #16h, r7, r1
  FFF077F1  710229            add     #30h+var_7, sp, r2
  FFF077F4  6673              mov.l   #7, r3
  FFF077F6  7F8F              smovf
  FFF077F8  716127            add     #27h, r6, r1 ; '''
  FFF077FB  3987FD            bsr.w   sub_FFF07582  ; XREF OUT: 0xFFF07582:sub_FFF07582
  FFF077FE  A281              mov.l   r1, 30h+var_8[sp]
  FFF07800  590528            movu.b  30h+var_8[sp], r5
  FFF07803  A28A              mov.l   r2, 30h+var_4[sp]
  FFF07805  6105              cmp     #0, r5
  FFF07807  212A              bne.b   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
  FFF07809  71761D            add     #1Dh, r7, r6
  FFF0780C  EF61              mov.l   r6, r1
  FFF0780E  710229            add     #30h+var_7, sp, r2
  FFF07811  6673              mov.l   #7, r3
  FFF07813  7F8F              smovf
  FFF07815  FB222D82F9FF      mov.l   #unk_FFF9822D, r2  ; XREF OUT: 0xFFF9822D:unk_FFF9822D
  FFF0781B  EF61              mov.l   r6, r1
  FFF0781D  6673              mov.l   #7, r3
  FFF0781F  05DC3D07          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF07823  6101              cmp     #0, r1
  FFF07825  12                beq.s   loc_FFF0782F  ; XREF OUT: 0xFFF0782F:loc_FFF0782F
  FFF07826  B775              movu.b  1Ch[r7], r5
  FFF07828  75257F            and     #7Fh, r5
  FFF0782B  755547            cmp     #47h, r5 ; 'G'
  FFF0782E  13                beq.s   loc_FFF07831  ; XREF OUT: 0xFFF07831:loc_FFF07831
loc_FFF0782F:
  ; XREF IN: 0xFFF07825(Code_Near_Jump)
  FFF0782F  6608              mov.l   #0, r8
loc_FFF07831:
  ; XREF IN: 0xFFF076F3(Code_Near_Jump), 0xFFF07705(Code_Near_Jump), 0xFFF0771C(Code_Near_Jump), 0xFFF0775B(Code_Near_Jump), 0xFFF0776F(Code_Near_Jump), 0xFFF07782(Code_Near_Jump), 0xFFF077A4(Code_Near_Jump), 0xFFF077BA(Code_Near_Jump), ... (+4)
  FFF07831  EF81              mov.l   r8, r1
  FFF07833  3F680F            rtsd    #3Ch, r6-r8
