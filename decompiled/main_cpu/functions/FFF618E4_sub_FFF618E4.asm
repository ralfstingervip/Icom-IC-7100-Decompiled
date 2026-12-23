; ============================================================================
; Function: sub_FFF618E4
; Address:  0xFFF618E4 - 0xFFF619E4 (size=256 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61AA3 (sub_FFF61A7F) [Code_Near_Call]
;   <- 0xFFF61B1E (sub_FFF61A7F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CEAE: '------.-m'
;   0xFFF9CE63: '******.*m         '
; ============================================================================

sub_FFF618E4:
  ; XREF IN: 0xFFF61AA3(Code_Near_Call), 0xFFF61B1E(Code_Near_Call)
  FFF618E4  6E68              pushm   r6-r8
  FFF618E6  6080              sub     #8, sp
  FFF618E8  EF27              mov.l   r2, r7
  FFF618EA  EF18              mov.l   r1, r8
  FFF618EC  FB22AECEF9FF      mov.l   #aM_4, r2; "------.-m"  ; XREF OUT: 0xFFF9CEAE:aM_4
  FFF618F2  6693              mov.l   #9, r3
  FFF618F4  EF71              mov.l   r7, r1
  FFF618F6  05059D01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF618FA  6606              mov.l   #0, r6
  FFF618FC  6101              cmp     #0, r1
  FFF618FE  3AD400            beq.w   loc_FFF619D2  ; XREF OUT: 0xFFF619D2:loc_FFF619D2
  FFF61901  FB2263CEF9FF      mov.l   #aM_5, r2; "******.*m         "  ; XREF OUT: 0xFFF9CE63:aM_5
  FFF61907  6693              mov.l   #9, r3
  FFF61909  EF71              mov.l   r7, r1
  FFF6190B  05F09C01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF6190F  6101              cmp     #0, r1
  FFF61911  2111              bne.b   loc_FFF61922  ; XREF OUT: 0xFFF61922:loc_FFF61922
  FFF61913  FB2263CEF9FF      mov.l   #aM_5, r2; "******.*m         "  ; XREF OUT: 0xFFF9CE63:aM_5
  FFF61919  6693              mov.l   #9, r3
  FFF6191B  EF81              mov.l   r8, r1
  FFF6191D  7F8F              smovf
  FFF6191F  3F6805            rtsd    #14h, r6-r8
loc_FFF61922:
  ; XREF IN: 0xFFF61911(Code_Near_Jump)
  FFF61922  EF01              mov.l   sp, r1
  FFF61924  EF72              mov.l   r7, r2
  FFF61926  6663              mov.l   #6, r3
  FFF61928  7F8F              smovf
  FFF6192A  6603              mov.l   #0, r3
  FFF6192C  754230            mov.l   #30h, r2 ; '0'
  FFF6192F  EF04              mov.l   sp, r4
loc_FFF61931:
  ; XREF IN: 0xFFF61941(Code_Near_Jump)
  FFF61931  5845              movu.b  [r4], r5
  FFF61933  755520            cmp     #20h, r5 ; ' '
  FFF61936  210F              bne.b   loc_FFF61945  ; XREF OUT: 0xFFF61945:loc_FFF61945
  FFF61938  6213              add     #1, r3
  FFF6193A  5B33              movu.b  r3, r3
  FFF6193C  FD2042            mov.b   r2, [r4+]
  FFF6193F  6153              cmp     #5, r3
  FFF61941  29F0              blt.b   loc_FFF61931  ; XREF OUT: 0xFFF61931:loc_FFF61931
  FFF61943  2E10              bra.b   loc_FFF61953  ; XREF OUT: 0xFFF61953:loc_FFF61953
loc_FFF61945:
  ; XREF IN: 0xFFF61936(Code_Near_Jump)
  FFF61945  FF2403            add     sp, r3, r4
  FFF61948  5845              movu.b  [r4], r5
  FFF6194A  75552D            cmp     #2Dh, r5 ; '-'
  FFF6194D  1E                bne.s   loc_FFF61953  ; XREF OUT: 0xFFF61953:loc_FFF61953
  FFF6194E  F84430            mov.b   #30h, [r4] ; '0'
  FFF61951  6616              mov.l   #1, r6
loc_FFF61953:
  ; XREF IN: 0xFFF61943(Code_Near_Jump), 0xFFF6194D(Code_Near_Jump)
  FFF61953  EF01              mov.l   sp, r1
  FFF61955  6662              mov.l   #6, r2
  FFF61957  051995FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6195B  6101              cmp     #0, r1
  FFF6195D  2075              beq.b   loc_FFF619D2  ; XREF OUT: 0xFFF619D2:loc_FFF619D2
  FFF6195F  717107            add     #7, r7, r1
  FFF61962  6612              mov.l   #1, r2
  FFF61964  050C95FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF61968  6101              cmp     #0, r1
  FFF6196A  2068              beq.b   loc_FFF619D2  ; XREF OUT: 0xFFF619D2:loc_FFF619D2
  FFF6196C  5805              movu.b  8+var_8[sp], r5
  FFF6196E  B00C              movu.b  8+var_7[sp], r4
  FFF61970  771540420F        mul     #0F4240h, r5
  FFF61975  7714A08601        mul     #186A0h, r4
  FFF6197A  4B45              add     r4, r5
  FFF6197C  B084              movu.b  8+var_6[sp], r4
  FFF6197E  76141027          mul     #2710h, r4
  FFF61982  4B45              add     r4, r5
  FFF61984  B08C              movu.b  8+var_5[sp], r4
  FFF61986  7614E803          mul     #3E8h, r4
  FFF6198A  4B45              add     r4, r5
  FFF6198C  B104              movu.b  8+var_4[sp], r4
  FFF6198E  751464            mul     #64h, r4 ; 'd'
  FFF61991  4B45              add     r4, r5
  FFF61993  B10C              movu.b  8+var_3[sp], r4
  FFF61995  63A4              mul     #0Ah, r4
  FFF61997  4B45              add     r4, r5
  FFF61999  7055E032D2FC      add     #-32DCD20h, r5, r5
  FFF6199F  497507            add     7[r7], r5
  FFF619A2  7154D0            add     #-30h, r5, r4
  FFF619A5  6106              cmp     #0, r6
  FFF619A7  1A                bne.s   loc_FFF619B1  ; XREF OUT: 0xFFF619B1:loc_FFF619B1
  FFF619A8  74047F969800      cmp     #98967Fh, r4
  FFF619AE  2424              bgtu.b  loc_FFF619D2  ; XREF OUT: 0xFFF619D2:loc_FFF619D2
  FFF619B0  08                bra.s   loc_FFF619B8  ; XREF OUT: 0xFFF619B8:loc_FFF619B8
loc_FFF619B1:
  ; XREF IN: 0xFFF619A7(Code_Near_Jump)
  FFF619B1  77043F420F        cmp     #0F423Fh, r4
  FFF619B6  241C              bgtu.b  loc_FFF619D2  ; XREF OUT: 0xFFF619D2:loc_FFF619D2
loc_FFF619B8:
  ; XREF IN: 0xFFF619B0(Code_Near_Jump)
  FFF619B8  6693              mov.l   #9, r3
  FFF619BA  EF81              mov.l   r8, r1
  FFF619BC  EF72              mov.l   r7, r2
  FFF619BE  7F8F              smovf
  FFF619C0  EF02              mov.l   sp, r2
  FFF619C2  6663              mov.l   #6, r3
  FFF619C4  EF81              mov.l   r8, r1
  FFF619C6  7F8F              smovf
  FFF619C8  6106              cmp     #0, r6
  FFF619CA  2017              beq.b   loc_FFF619E1  ; XREF OUT: 0xFFF619E1:loc_FFF619E1
  FFF619CC  F8842D            mov.b   #2Dh, [r8] ; '-'
  FFF619CF  3F6805            rtsd    #14h, r6-r8
loc_FFF619D2:
  ; XREF IN: 0xFFF618FE(Code_Near_Jump), 0xFFF6195D(Code_Near_Jump), 0xFFF6196A(Code_Near_Jump), 0xFFF619AE(Code_Near_Jump), 0xFFF619B6(Code_Near_Jump)
  FFF619D2  FB22AECEF9FF      mov.l   #aM_4, r2; "------.-m"  ; XREF OUT: 0xFFF9CEAE:aM_4
  FFF619D8  6693              mov.l   #9, r3
  FFF619DA  EF81              mov.l   r8, r1
  FFF619DC  7F8F              smovf
  FFF619DE  3F6805            rtsd    #14h, r6-r8
loc_FFF619E1:
  ; XREF IN: 0xFFF619CA(Code_Near_Jump)
  FFF619E1  3F6805            rtsd    #14h, r6-r8
