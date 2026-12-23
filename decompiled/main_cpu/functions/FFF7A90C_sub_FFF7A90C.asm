; ============================================================================
; Function: sub_FFF7A90C
; Address:  0xFFF7A90C - 0xFFF7A9AC (size=160 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF7A9B8 (sub_FFF7A9AC) [Code_Near_Call]
;   <- 0xFFF7AA43 (sub_FFF7A9FF) [Code_Near_Call]
;   <- 0xFFF7AADA (sub_FFF7AA96) [Code_Near_Call]
;   <- 0xFFF7AB99 (sub_FFF7AB17) [Code_Near_Call]
; ============================================================================

sub_FFF7A90C:
  ; XREF IN: 0xFFF7A9B8(Code_Near_Call), 0xFFF7AA43(Code_Near_Call), 0xFFF7AADA(Code_Near_Call), 0xFFF7AB99(Code_Near_Call)
  FFF7A90C  7EA6              push.l  r6
  FFF7A90E  EF26              mov.l   r2, r6
  FFF7A910  6102              cmp     #0, r2
  FFF7A912  3A9100            beq.w   loc_FFF7A9A3  ; XREF OUT: 0xFFF7A9A3:loc_FFF7A9A3
  FFF7A915  61C6              cmp     #0Ch, r6
  FFF7A917  2505              bleu.b  loc_FFF7A91C  ; XREF OUT: 0xFFF7A91C:loc_FFF7A91C
  FFF7A919  388A00            bra.w   loc_FFF7A9A3  ; XREF OUT: 0xFFF7A9A3:loc_FFF7A9A3
loc_FFF7A91C:
  ; XREF IN: 0xFFF7A917(Code_Near_Jump)
  FFF7A91C  6103              cmp     #0, r3
  FFF7A91E  3A8500            beq.w   loc_FFF7A9A3  ; XREF OUT: 0xFFF7A9A3:loc_FFF7A9A3
  FFF7A921  660F              mov.l   #0, r15
  FFF7A923  FD74C103          tst     #3, r1
  FFF7A927  2121              bne.b   loc_FFF7A948  ; XREF OUT: 0xFFF7A948:loc_FFF7A948
  FFF7A929  EF15              mov.l   r1, r5
  FFF7A92B  FD748564          div     #64h, r5 ; 'd'
  FFF7A92F  751564            mul     #64h, r5 ; 'd'
  FFF7A932  FF0451            sub     r5, r1, r4
  FFF7A935  2111              bne.b   loc_FFF7A946  ; XREF OUT: 0xFFF7A946:loc_FFF7A946
  FFF7A937  EF15              mov.l   r1, r5
  FFF7A939  FD78859001        div     #190h, r5
  FFF7A93E  76159001          mul     #190h, r5
  FFF7A942  FF0451            sub     r5, r1, r4
  FFF7A945  1B                bne.s   loc_FFF7A948  ; XREF OUT: 0xFFF7A948:loc_FFF7A948
loc_FFF7A946:
  ; XREF IN: 0xFFF7A935(Code_Near_Jump)
  FFF7A946  661F              mov.l   #1, r15
loc_FFF7A948:
  ; XREF IN: 0xFFF7A927(Code_Near_Jump), 0xFFF7A945(Code_Near_Jump)
  FFF7A948  6126              cmp     #2, r6
  FFF7A94A  210E              bne.b   loc_FFF7A958  ; XREF OUT: 0xFFF7A958:loc_FFF7A958
  FFF7A94C  75451C            mov.l   #1Ch, r5
  FFF7A94F  610F              cmp     #0, r15
  FFF7A951  14                beq.s   loc_FFF7A955  ; XREF OUT: 0xFFF7A955:loc_FFF7A955
  FFF7A952  75451D            mov.l   #1Dh, r5
loc_FFF7A955:
  ; XREF IN: 0xFFF7A951(Code_Near_Jump)
  FFF7A955  EF54              mov.l   r5, r4
  FFF7A957  0A                bra.s   loc_FFF7A961  ; XREF OUT: 0xFFF7A961:loc_FFF7A961
loc_FFF7A958:
  ; XREF IN: 0xFFF7A94A(Code_Near_Jump)
  FFF7A958  FB4239D5F9FF      mov.l   #unk_FFF9D539, r4  ; XREF OUT: 0xFFF9D539:unk_FFF9D539
  FFF7A95E  FEC644            movu.b  [r6, r4], r4
loc_FFF7A961:
  ; XREF IN: 0xFFF7A957(Code_Near_Jump)
  FFF7A961  4743              cmp     r4, r3
  FFF7A963  2A40              bgt.b   loc_FFF7A9A3  ; XREF OUT: 0xFFF7A9A3:loc_FFF7A9A3
  FFF7A965  711503            add     #3, r1, r5
  FFF7A968  FD748504          div     #4, r5
  FFF7A96C  EF12              mov.l   r1, r2
  FFF7A96E  76126D01          mul     #16Dh, r2
  FFF7A972  4B52              add     r5, r2
  FFF7A974  711563            add     #63h, r1, r5 ; 'c'
  FFF7A977  FD748564          div     #64h, r5 ; 'd'
  FFF7A97B  4352              sub     r5, r2
  FFF7A97D  72158F01          add     #18Fh, r1, r5
  FFF7A981  FD78859001        div     #190h, r5
  FFF7A986  4B52              add     r5, r2
  FFF7A988  FB52DC6FF9FF      mov.l   #unk_FFF96FDC, r5  ; XREF OUT: 0xFFF96FDC:unk_FFF96FDC
  FFF7A98E  FE5654            mov.w   [r6, r5], r4
  FFF7A991  7131FF            add     #-1, r3, r1
  FFF7A994  4B42              add     r4, r2
  FFF7A996  4B21              add     r2, r1
  FFF7A998  610F              cmp     #0, r15
  FFF7A99A  200F              beq.b   loc_FFF7A9A9  ; XREF OUT: 0xFFF7A9A9:loc_FFF7A9A9
  FFF7A99C  6126              cmp     #2, r6
  FFF7A99E  250B              bleu.b  loc_FFF7A9A9  ; XREF OUT: 0xFFF7A9A9:loc_FFF7A9A9
  FFF7A9A0  6211              add     #1, r1
  FFF7A9A2  0F                bra.s   loc_FFF7A9A9  ; XREF OUT: 0xFFF7A9A9:loc_FFF7A9A9
loc_FFF7A9A3:
  ; XREF IN: 0xFFF7A912(Code_Near_Jump), 0xFFF7A919(Code_Near_Jump), 0xFFF7A91E(Code_Near_Jump), 0xFFF7A963(Code_Near_Jump)
  FFF7A9A3  FB16FF            mov.l   #-1, r1
  FFF7A9A6  3F6601            rtsd    #4, r6-r6
loc_FFF7A9A9:
  ; XREF IN: 0xFFF7A99A(Code_Near_Jump), 0xFFF7A99E(Code_Near_Jump), 0xFFF7A9A2(Code_Near_Jump)
  FFF7A9A9  3F6601            rtsd    #4, r6-r6
