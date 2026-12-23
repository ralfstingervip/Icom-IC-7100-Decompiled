; ============================================================================
; Function: sub_FFF1B4E3
; Address:  0xFFF1B4E3 - 0xFFF1B592 (size=175 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF09860 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2CC71 (sub_FFF2CC47) [Code_Near_Call]
;   <- 0xFFF2CD15 (sub_FFF2CCBC) [Code_Near_Call]
;   <- 0xFFF2CD45 (sub_FFF2CCBC) [Code_Near_Call]
;   <- 0xFFF304D5 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF323F1 (sub_FFF323C2) [Code_Near_Call]
;   <- 0xFFF3267A (sub_FFF325E7) [Code_Near_Call]
; ============================================================================

sub_FFF1B4E3:
  ; XREF IN: 0xFFF09860(Code_Near_Call), 0xFFF2CC71(Code_Near_Call), 0xFFF2CD15(Code_Near_Call), 0xFFF2CD45(Code_Near_Call), 0xFFF304D5(Code_Near_Call), 0xFFF323F1(Code_Near_Call), 0xFFF3267A(Code_Near_Call)
  FFF1B4E3  6E68              pushm   r6-r8
  FFF1B4E5  7100D0            add     #-30h, sp, sp
  FFF1B4E8  EF38              mov.l   r3, r8
  FFF1B4EA  EF27              mov.l   r2, r7
  FFF1B4EC  EF16              mov.l   r1, r6
  FFF1B4EE  FB22FBE2F9FF      mov.l   #unk_FFF9E2FB, r2  ; XREF OUT: 0xFFF9E2FB:unk_FFF9E2FB
  FFF1B4F4  EF01              mov.l   sp, r1
  FFF1B4F6  754330            mov.l   #30h, r3 ; '0'
  FFF1B4F9  7F8F              smovf
  FFF1B4FB  76066D07          cmp     #76Dh, r6
  FFF1B4FF  2205              bgeu.b  loc_FFF1B504  ; XREF OUT: 0xFFF1B504:loc_FFF1B504
  FFF1B501  388C00            bra.w   loc_FFF1B58D  ; XREF OUT: 0xFFF1B58D:loc_FFF1B58D
loc_FFF1B504:
  ; XREF IN: 0xFFF1B4FF(Code_Near_Jump)
  FFF1B504  6117              cmp     #1, r7
  FFF1B506  2205              bgeu.b  loc_FFF1B50B  ; XREF OUT: 0xFFF1B50B:loc_FFF1B50B
  FFF1B508  388500            bra.w   loc_FFF1B58D  ; XREF OUT: 0xFFF1B58D:loc_FFF1B58D
loc_FFF1B50B:
  ; XREF IN: 0xFFF1B506(Code_Near_Jump)
  FFF1B50B  61C7              cmp     #0Ch, r7
  FFF1B50D  2505              bleu.b  loc_FFF1B512  ; XREF OUT: 0xFFF1B512:loc_FFF1B512
  FFF1B50F  387E00            bra.w   loc_FFF1B58D  ; XREF OUT: 0xFFF1B58D:loc_FFF1B58D
loc_FFF1B512:
  ; XREF IN: 0xFFF1B50D(Code_Near_Jump)
  FFF1B512  6127              cmp     #2, r7
  FFF1B514  212F              bne.b   loc_FFF1B543  ; XREF OUT: 0xFFF1B543:loc_FFF1B543
  FFF1B516  A80A              mov.l   30h+var_2C[sp], r2
  FFF1B518  6613              mov.l   #1, r3
  FFF1B51A  FD74C603          tst     #3, r6
  FFF1B51E  2110              bne.b   loc_FFF1B52E  ; XREF OUT: 0xFFF1B52E:loc_FFF1B52E
  FFF1B520  EF65              mov.l   r6, r5
  FFF1B522  FD749564          divu    #64h, r5 ; 'd'
  FFF1B526  751564            mul     #64h, r5 ; 'd'
  FFF1B529  FF0456            sub     r5, r6, r4
  FFF1B52C  2113              bne.b   loc_FFF1B53F  ; XREF OUT: 0xFFF1B53F:loc_FFF1B53F
loc_FFF1B52E:
  ; XREF IN: 0xFFF1B51E(Code_Near_Jump)
  FFF1B52E  EF65              mov.l   r6, r5
  FFF1B530  FD78959001        divu    #190h, r5
  FFF1B535  76159001          mul     #190h, r5
  FFF1B539  FF0456            sub     r5, r6, r4
  FFF1B53C  13                beq.s   loc_FFF1B53F  ; XREF OUT: 0xFFF1B53F:loc_FFF1B53F
  FFF1B53D  6603              mov.l   #0, r3
loc_FFF1B53F:
  ; XREF IN: 0xFFF1B52C(Code_Near_Jump), 0xFFF1B53C(Code_Near_Jump)
  FFF1B53F  FF2523            add     r2, r3, r5
  FFF1B542  0F                bra.s   loc_FFF1B549  ; XREF OUT: 0xFFF1B549:loc_FFF1B549
loc_FFF1B543:
  ; XREF IN: 0xFFF1B514(Code_Near_Jump)
  FFF1B543  7104FC            add     #30h+var_34, sp, r4
  FFF1B546  FE6745            mov.l   [r7, r4], r5
loc_FFF1B549:
  ; XREF IN: 0xFFF1B542(Code_Near_Jump)
  FFF1B549  6118              cmp     #1, r8
  FFF1B54B  2342              bltu.b  loc_FFF1B58D  ; XREF OUT: 0xFFF1B58D:loc_FFF1B58D
  FFF1B54D  4758              cmp     r5, r8
  FFF1B54F  243E              bgtu.b  loc_FFF1B58D  ; XREF OUT: 0xFFF1B58D:loc_FFF1B58D
  FFF1B551  6117              cmp     #1, r7
  FFF1B553  14                beq.s   loc_FFF1B557  ; XREF OUT: 0xFFF1B557:loc_FFF1B557
  FFF1B554  6127              cmp     #2, r7
  FFF1B556  1D                bne.s   loc_FFF1B55B  ; XREF OUT: 0xFFF1B55B:loc_FFF1B55B
loc_FFF1B557:
  ; XREF IN: 0xFFF1B553(Code_Near_Jump)
  FFF1B557  6016              sub     #1, r6
  FFF1B559  62C7              add     #0Ch, r7
loc_FFF1B55B:
  ; XREF IN: 0xFFF1B556(Code_Near_Jump)
  FFF1B55B  EF65              mov.l   r6, r5
  FFF1B55D  FD8264            shlr    #2, r6, r4
  FFF1B560  FD749564          divu    #64h, r5 ; 'd'
  FFF1B564  4B64              add     r6, r4
  FFF1B566  4354              sub     r5, r4
  FFF1B568  EF75              mov.l   r7, r5
  FFF1B56A  63D5              mul     #0Dh, r5
  FFF1B56C  FD78969001        divu    #190h, r6
  FFF1B571  6285              add     #8, r5
  FFF1B573  FD749505          divu    #5, r5
  FFF1B577  4B64              add     r6, r4
  FFF1B579  FF2145            add     r4, r5, r1
  FFF1B57C  4B81              add     r8, r1
  FFF1B57E  EF15              mov.l   r1, r5
  FFF1B580  FD749507          divu    #7, r5
  FFF1B584  6375              mul     #7, r5
  FFF1B586  4351              sub     r5, r1
  FFF1B588  6211              add     #1, r1
  FFF1B58A  3F680F            rtsd    #3Ch, r6-r8 ; '<'
loc_FFF1B58D:
  ; XREF IN: 0xFFF1B501(Code_Near_Jump), 0xFFF1B508(Code_Near_Jump), 0xFFF1B50F(Code_Near_Jump), 0xFFF1B54B(Code_Near_Jump), 0xFFF1B54F(Code_Near_Jump)
  FFF1B58D  6601              mov.l   #0, r1
  FFF1B58F  3F680F            rtsd    #3Ch, r6-r8
