; ============================================================================
; Function: sub_FFF7563D
; Address:  0xFFF7563D - 0xFFF7572D (size=240 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF77479 (sub_FFF77479) [Code_Near_Call]
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF7271A (sub_FFF7271A) [Code_Near_Call]
;   -> 0xFFF7302B (sub_FFF7302B) [Code_Near_Call]
;   -> 0xFFF725A8 (sub_FFF725A8) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF774A0 (sub_FFF774A0) [Code_Near_Call]
; ============================================================================

sub_FFF7563D:
  ; XREF IN: 0xFFF87E00(Data_Offset)
  FFF7563D  6E6D              pushm   r6-r13
  FFF7563F  6080              sub     #8, sp
  FFF75641  ED1F0D            mov.l   34h[r1], r15
  FFF75644  5815              movu.b  [r1], r5
  FFF75646  EF3D              mov.l   r3, r13
  FFF75648  EF2B              mov.l   r2, r11
  FFF7564A  EF19              mov.l   r1, r9
  FFF7564C  E70F01            mov.l   r15, 8+var_4[sp]
  FFF7564F  EDF71E            mov.l   78h[r15], r7
  FFF75652  6608              mov.l   #0, r8
  FFF75654  6125              cmp     #2, r5
  FFF75656  3AD000            beq.w   loc_FFF75726  ; XREF OUT: 0xFFF75726:loc_FFF75726
  FFF75659  5DF502            movu.w  4[r15], r5
  FFF7565C  7C05              btst    #0, r5
  FFF7565E  3BC800            bne.w   loc_FFF75726  ; XREF OUT: 0xFFF75726:loc_FFF75726
  FFF75661  EF91              mov.l   r9, r1
  FFF75663  05161E00          bsr.a   sub_FFF77479  ; XREF OUT: 0xFFF77479:sub_FFF77479
  FFF75667  EF91              mov.l   r9, r1
  FFF75669  057E2800          bsr.a   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF7566D  ED9305            mov.l   14h[r9], r3
  FFF75670  AFF4              mov.l   78h[r7], r4
  FFF75672  ED7522            mov.l   88h[r7], r5
  FFF75675  EF3C              mov.l   r3, r12
  FFF75677  FD614C            shar    r4, r12
  FFF7567A  715AFF            add     #-1, r5, r10
  FFF7567D  533A              and     r3, r10
  FFF7567F  47BC              cmp     r11, r12
  FFF75681  2205              bgeu.b  loc_FFF75686  ; XREF OUT: 0xFFF75686:loc_FFF75686
  FFF75683  389400            bra.w   loc_FFF75717  ; XREF OUT: 0xFFF75717:loc_FFF75717
loc_FFF75686:
  ; XREF IN: 0xFFF75681(Code_Near_Jump)
  FFF75686  47BC              cmp     r11, r12
  FFF75688  18                bne.s   loc_FFF75690  ; XREF OUT: 0xFFF75690:loc_FFF75690
  FFF75689  47AD              cmp     r10, r13
  FFF7568B  2505              bleu.b  loc_FFF75690  ; XREF OUT: 0xFFF75690:loc_FFF75690
  FFF7568D  388A00            bra.w   loc_FFF75717  ; XREF OUT: 0xFFF75717:loc_FFF75717
loc_FFF75690:
  ; XREF IN: 0xFFF75688(Code_Near_Jump), 0xFFF7568B(Code_Near_Jump)
  FFF75690  ED7420            mov.l   80h[r7], r4
  FFF75693  EFB6              mov.l   r11, r6
  FFF75695  FD6046            shlr    r4, r6
  FFF75698  610D              cmp     #0, r13
  FFF7569A  210D              bne.b   loc_FFF756A7  ; XREF OUT: 0xFFF756A7:loc_FFF756A7
  FFF7569C  6612              mov.l   #1, r2
  FFF7569E  FD6242            shll    r4, r2
  FFF756A1  6012              sub     #1, r2
  FFF756A3  FC332B            tst     r2, r11
  FFF756A6  13                beq.s   loc_FFF756A9  ; XREF OUT: 0xFFF756A9:loc_FFF756A9
loc_FFF756A7:
  ; XREF IN: 0xFFF7569A(Code_Near_Jump)
  FFF756A7  6216              add     #1, r6
loc_FFF756A9:
  ; XREF IN: 0xFFF756A6(Code_Near_Jump)
  FFF756A9  ED7521            mov.l   84h[r7], r5
  FFF756AC  AF7C              mov.l   74h[r7], r4
  FFF756AE  4B35              add     r3, r5
  FFF756B0  6015              sub     #1, r5
  FFF756B2  FD6045            shlr    r4, r5
  FFF756B5  EF57              mov.l   r5, r7
  FFF756B7  4756              cmp     r5, r6
  FFF756B9  202A              beq.b   loc_FFF756E3  ; XREF OUT: 0xFFF756E3:loc_FFF756E3
  FFF756BB  EF03              mov.l   sp, r3
  FFF756BD  EF91              mov.l   r9, r1
  FFF756BF  EF62              mov.l   r6, r2
  FFF756C1  3959D0            bsr.w   sub_FFF7271A  ; XREF OUT: 0xFFF7271A:sub_FFF7271A
  FFF756C4  711800            add     #0, r1, r8
  FFF756C7  2954              blt.b   loc_FFF7571B  ; XREF OUT: 0xFFF7571B:loc_FFF7571B
  FFF756C9  EC02              mov.l   8+var_8[sp], r2
  FFF756CB  FB8AFDB9          mov.l   #-4603h, r8
  FFF756CF  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF756D5  2046              beq.b   loc_FFF7571B  ; XREF OUT: 0xFFF7571B:loc_FFF7571B
  FFF756D7  FF0367            sub     r6, r7, r3
  FFF756DA  EF91              mov.l   r9, r1
  FFF756DC  EF64              mov.l   r6, r4
  FFF756DE  394DD9            bsr.w   sub_FFF7302B  ; XREF OUT: 0xFFF7302B:sub_FFF7302B
  FFF756E1  EF18              mov.l   r1, r8
loc_FFF756E3:
  ; XREF IN: 0xFFF756B9(Code_Near_Jump)
  FFF756E3  47BC              cmp     r11, r12
  FFF756E5  1D                bne.s   loc_FFF756EA  ; XREF OUT: 0xFFF756EA:loc_FFF756EA
  FFF756E6  47AD              cmp     r10, r13
  FFF756E8  2033              beq.b   loc_FFF7571B  ; XREF OUT: 0xFFF7571B:loc_FFF7571B
loc_FFF756EA:
  ; XREF IN: 0xFFF756E5(Code_Near_Jump)
  FFF756EA  ED0F01            mov.l   8+var_4[sp], r15
  FFF756ED  59F446            movu.b  46h[r15], r4
  FFF756F0  FD624B            shll    r4, r11
  FFF756F3  FF25BD            add     r11, r13, r5
  FFF756F6  E79505            mov.l   r5, 14h[r9]
  FFF756F9  6105              cmp     #0, r5
  FFF756FB  18                bne.s   loc_FFF75703  ; XREF OUT: 0xFFF75703:loc_FFF75703
  FFF756FC  EF91              mov.l   r9, r1
  FFF756FE  39AACE            bsr.w   sub_FFF725A8  ; XREF OUT: 0xFFF725A8:sub_FFF725A8
  FFF75701  2E1A              bra.b   loc_FFF7571B  ; XREF OUT: 0xFFF7571B:loc_FFF7571B
loc_FFF75703:
  ; XREF IN: 0xFFF756FB(Code_Near_Jump)
  FFF75703  71911C            add     #1Ch, r9, r1
  FFF75706  05AB4E00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF7570A  E5990708          mov.l   1Ch[r9], 20h[r9]
  FFF7570E  5D9501            movu.w  2[r9], r5
  FFF75711  65E5              or      #0Eh, r5
  FFF75713  D79501            mov.w   r5, 2[r9]
  FFF75716  0D                bra.s   loc_FFF7571B  ; XREF OUT: 0xFFF7571B:loc_FFF7571B
loc_FFF75717:
  ; XREF IN: 0xFFF75683(Code_Near_Jump), 0xFFF7568D(Code_Near_Jump)
  FFF75717  FB8AF0B9          mov.l   #-4610h, r8
loc_FFF7571B:
  ; XREF IN: 0xFFF756C7(Code_Near_Jump), 0xFFF756D5(Code_Near_Jump), 0xFFF756E8(Code_Near_Jump), 0xFFF75701(Code_Near_Jump), 0xFFF75716(Code_Near_Jump)
  FFF7571B  EF91              mov.l   r9, r1
  FFF7571D  05831D00          bsr.a   sub_FFF774A0  ; XREF OUT: 0xFFF774A0:sub_FFF774A0
  FFF75721  EF81              mov.l   r8, r1
  FFF75723  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF75726:
  ; XREF IN: 0xFFF75656(Code_Near_Jump), 0xFFF7565E(Code_Near_Jump)
  FFF75726  FB1AF9B9          mov.l   #-4607h, r1
  FFF7572A  3F6D0A            rtsd    #28h, r6-r13
