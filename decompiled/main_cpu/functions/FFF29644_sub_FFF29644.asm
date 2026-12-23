; ============================================================================
; Function: sub_FFF29644
; Address:  0xFFF29644 - 0xFFF2975F (size=283 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF293C2 (sub_FFF29371) [Code_Near_Call]
;   <- 0xFFF29456 (sub_FFF29417) [Code_Near_Call]
; ============================================================================

sub_FFF29644:
  ; XREF IN: 0xFFF293C2(Code_Near_Call), 0xFFF29456(Code_Near_Call)
  FFF29644  6E6D              pushm   r6-r13
  FFF29646  6080              sub     #8, sp
  FFF29648  590D2C            movu.b  8+arg_0[sp], r13
  FFF2964B  5B33              movu.b  r3, r3
  FFF2964D  6607              mov.l   #0, r7
  FFF2964F  71D5FF            add     #-1, r13, r5
  FFF29652  E303              mov.l   r3, 8+var_8[sp]
  FFF29654  EF79              mov.l   r7, r9
  FFF29656  8105              mov.b   r5, 8+var_4[sp]
  FFF29658  EF26              mov.l   r2, r6
  FFF2965A  EF18              mov.l   r1, r8
  FFF2965C  EF4A              mov.l   r4, r10
  FFF2965E  FBC25851F8FF      mov.l   #unk_FFF85158, r12  ; XREF OUT: 0xFFF85158:unk_FFF85158
  FFF29664  FBB26051F8FF      mov.l   #unk_FFF85160, r11  ; XREF OUT: 0xFFF85160:unk_FFF85160
  FFF2966A  38E200            bra.w   loc_FFF2974C  ; XREF OUT: 0xFFF2974C:loc_FFF2974C
loc_FFF2966D:
  ; XREF IN: 0xFFF29751(Code_Near_Jump)
  FFF2966D  EC0E              mov.l   8+var_8[sp], r14
  FFF2966F  EC81              mov.l   [r8], r1
  FFF29671  ED8201            mov.l   4[r8], r2
  FFF29674  611E              cmp     #1, r14
  FFF29676  2015              beq.b   loc_FFF2968B  ; XREF OUT: 0xFFF2968B:loc_FFF2968B
  FFF29678  740180C3C901      cmp     #1C9C380h, r1
  FFF2967E  230D              bltu.b  loc_FFF2968B  ; XREF OUT: 0xFFF2968B:loc_FFF2968B
  FFF29680  74017F5B7504      cmp     #4755B7Fh, r1
  FFF29686  2405              bgtu.b  loc_FFF2968B  ; XREF OUT: 0xFFF2968B:loc_FFF2968B
  FFF29688  38C200            bra.w   loc_FFF2974A  ; XREF OUT: 0xFFF2974A:loc_FFF2974A
loc_FFF2968B:
  ; XREF IN: 0xFFF29676(Code_Near_Jump), 0xFFF2967E(Code_Near_Jump), 0xFFF29686(Code_Near_Jump)
  FFF2968B  5BAA              movu.b  r10, r10
  FFF2968D  610A              cmp     #0, r10
  FFF2968F  19                bne.s   loc_FFF29698  ; XREF OUT: 0xFFF29698:loc_FFF29698
  FFF29690  7701582F50        cmp     #502F58h, r1
  FFF29695  3AB500            beq.w   loc_FFF2974A  ; XREF OUT: 0xFFF2974A:loc_FFF2974A
loc_FFF29698:
  ; XREF IN: 0xFFF2968F(Code_Near_Jump)
  FFF29698  740100990D04      cmp     #40D9900h, r1
  FFF2969E  3AAC00            beq.w   loc_FFF2974A  ; XREF OUT: 0xFFF2974A:loc_FFF2974A
  FFF296A1  590E2D            movu.b  8+arg_1[sp], r14
  FFF296A4  610E              cmp     #0, r14
  FFF296A6  212A              bne.b   loc_FFF296D0  ; XREF OUT: 0xFFF296D0:loc_FFF296D0
  FFF296A8  663F              mov.l   #3, r15
  FFF296AA  FB323C51F8FF      mov.l   #unk_FFF8513C, r3  ; XREF OUT: 0xFFF8513C:unk_FFF8513C
loc_FFF296B0:
  ; XREF IN: 0xFFF296CE(Code_Near_Jump)
  FFF296B0  EC34              mov.l   [r3], r4
  FFF296B2  4714              cmp     r1, r4
  FFF296B4  220A              bgeu.b  loc_FFF296BE  ; XREF OUT: 0xFFF296BE:loc_FFF296BE
  FFF296B6  06853101          cmp     4[r3].l, r1
  FFF296BA  2204              bgeu.b  loc_FFF296BE  ; XREF OUT: 0xFFF296BE:loc_FFF296BE
  FFF296BC  EF41              mov.l   r4, r1
loc_FFF296BE:
  ; XREF IN: 0xFFF296B4(Code_Near_Jump), 0xFFF296BA(Code_Near_Jump)
  FFF296BE  4724              cmp     r2, r4
  FFF296C0  220A              bgeu.b  loc_FFF296CA  ; XREF OUT: 0xFFF296CA:loc_FFF296CA
  FFF296C2  A83D              mov.l   4[r3], r5
  FFF296C4  4752              cmp     r5, r2
  FFF296C6  2204              bgeu.b  loc_FFF296CA  ; XREF OUT: 0xFFF296CA:loc_FFF296CA
  FFF296C8  EF52              mov.l   r5, r2
loc_FFF296CA:
  ; XREF IN: 0xFFF296C0(Code_Near_Jump), 0xFFF296C6(Code_Near_Jump)
  FFF296CA  6283              add     #8, r3
  FFF296CC  601F              sub     #1, r15
  FFF296CE  21E2              bne.b   loc_FFF296B0  ; XREF OUT: 0xFFF296B0:loc_FFF296B0
loc_FFF296D0:
  ; XREF IN: 0xFFF296A6(Code_Near_Jump)
  FFF296D0  590E2E            movu.b  8+arg_2[sp], r14
  FFF296D3  610E              cmp     #0, r14
  FFF296D5  2121              bne.b   loc_FFF296F6  ; XREF OUT: 0xFFF296F6:loc_FFF296F6
  FFF296D7  FB525451F8FF      mov.l   #unk_FFF85154, r5  ; XREF OUT: 0xFFF85154:unk_FFF85154
  FFF296DD  EC54              mov.l   [r5], r4
  FFF296DF  4714              cmp     r1, r4
  FFF296E1  2209              bgeu.b  loc_FFF296EA  ; XREF OUT: 0xFFF296EA:loc_FFF296EA
  FFF296E3  0684C1            cmp     [r12].l, r1
  FFF296E6  2204              bgeu.b  loc_FFF296EA  ; XREF OUT: 0xFFF296EA:loc_FFF296EA
  FFF296E8  EF41              mov.l   r4, r1
loc_FFF296EA:
  ; XREF IN: 0xFFF296E1(Code_Near_Jump), 0xFFF296E6(Code_Near_Jump)
  FFF296EA  4724              cmp     r2, r4
  FFF296EC  220A              bgeu.b  loc_FFF296F6  ; XREF OUT: 0xFFF296F6:loc_FFF296F6
  FFF296EE  ECC5              mov.l   [r12], r5
  FFF296F0  4752              cmp     r5, r2
  FFF296F2  2204              bgeu.b  loc_FFF296F6  ; XREF OUT: 0xFFF296F6:loc_FFF296F6
  FFF296F4  EF52              mov.l   r5, r2
loc_FFF296F6:
  ; XREF IN: 0xFFF296D5(Code_Near_Jump), 0xFFF296EC(Code_Near_Jump), 0xFFF296F2(Code_Near_Jump)
  FFF296F6  611D              cmp     #1, r13
  FFF296F8  15                beq.s   loc_FFF296FD  ; XREF OUT: 0xFFF296FD:loc_FFF296FD
  FFF296F9  612D              cmp     #2, r13
  FFF296FB  2130              bne.b   loc_FFF2972B  ; XREF OUT: 0xFFF2972B:loc_FFF2972B
loc_FFF296FD:
  ; XREF IN: 0xFFF296F8(Code_Near_Jump)
  FFF296FD  590E04            movu.b  8+var_4[sp], r14
  FFF29700  FB425C51F8FF      mov.l   #unk_FFF8515C, r4  ; XREF OUT: 0xFFF8515C:unk_FFF8515C
  FFF29706  FDC1EF            shll    #1, r14, r15
  FFF29709  6C2F              shll    #2, r15
  FFF2970B  4BF4              add     r15, r4
  FFF2970D  EC43              mov.l   [r4], r3
  FFF2970F  4713              cmp     r1, r3
  FFF29711  220C              bgeu.b  loc_FFF2971D  ; XREF OUT: 0xFFF2971D:loc_FFF2971D
  FFF29713  FF25BF            add     r11, r15, r5
  FFF29716  068451            cmp     [r5].l, r1
  FFF29719  2204              bgeu.b  loc_FFF2971D  ; XREF OUT: 0xFFF2971D:loc_FFF2971D
  FFF2971B  EF31              mov.l   r3, r1
loc_FFF2971D:
  ; XREF IN: 0xFFF29711(Code_Near_Jump), 0xFFF29719(Code_Near_Jump)
  FFF2971D  4723              cmp     r2, r3
  FFF2971F  220C              bgeu.b  loc_FFF2972B  ; XREF OUT: 0xFFF2972B:loc_FFF2972B
  FFF29721  4BBF              add     r11, r15
  FFF29723  ECF5              mov.l   [r15], r5
  FFF29725  4752              cmp     r5, r2
  FFF29727  2204              bgeu.b  loc_FFF2972B  ; XREF OUT: 0xFFF2972B:loc_FFF2972B
  FFF29729  EF52              mov.l   r5, r2
loc_FFF2972B:
  ; XREF IN: 0xFFF296FB(Code_Near_Jump), 0xFFF2971F(Code_Near_Jump), 0xFFF29727(Code_Near_Jump)
  FFF2972B  5B99              movu.b  r9, r9
  FFF2972D  6109              cmp     #0, r9
  FFF2972F  2010              beq.b   loc_FFF2973F  ; XREF OUT: 0xFFF2973F:loc_FFF2973F
  FFF29731  717501            add     #1, r7, r5
  FFF29734  4715              cmp     r1, r5
  FFF29736  200E              beq.b   loc_FFF29744  ; XREF OUT: 0xFFF29744:loc_FFF29744
  FFF29738  4771              cmp     r7, r1
  FFF2973A  250A              bleu.b  loc_FFF29744  ; XREF OUT: 0xFFF29744:loc_FFF29744
  FFF2973C  FD2267            mov.l   r7, [r6+]
loc_FFF2973F:
  ; XREF IN: 0xFFF2972F(Code_Near_Jump)
  FFF2973F  6219              add     #1, r9
  FFF29741  FD2261            mov.l   r1, [r6+]
loc_FFF29744:
  ; XREF IN: 0xFFF29736(Code_Near_Jump), 0xFFF2973A(Code_Near_Jump)
  FFF29744  4727              cmp     r2, r7
  FFF29746  2204              bgeu.b  loc_FFF2974A  ; XREF OUT: 0xFFF2974A:loc_FFF2974A
  FFF29748  EF27              mov.l   r2, r7
loc_FFF2974A:
  ; XREF IN: 0xFFF29688(Code_Near_Jump), 0xFFF29695(Code_Near_Jump), 0xFFF2969E(Code_Near_Jump), 0xFFF29746(Code_Near_Jump)
  FFF2974A  6288              add     #8, r8
loc_FFF2974C:
  ; XREF IN: 0xFFF2966A(Code_Near_Jump)
  FFF2974C  5885              movu.b  [r8], r5
  FFF2974E  7555FF            cmp     #-1, r5
  FFF29751  3B1CFF            bne.w   loc_FFF2966D  ; XREF OUT: 0xFFF2966D:loc_FFF2966D
  FFF29754  E367              mov.l   r7, [r6]
  FFF29756  F96601FF          mov.l   #-1, 4[r6]
  FFF2975A  5B91              movu.b  r9, r1
  FFF2975C  3F6D0A            rtsd    #28h, r6-r13
