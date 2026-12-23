; ============================================================================
; Function: sub_FFF0887C
; Address:  0xFFF0887C - 0xFFF0891C (size=160 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
;   -> 0xFFF17C27 (sub_FFF17C27) [Code_Near_Call]
; ============================================================================

sub_FFF0887C:
  ; XREF IN: 0xFFF7DAB4(Data_Offset)
  FFF0887C  6E67              pushm   r6-r7
  FFF0887E  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF08884  EF17              mov.l   r1, r7
  FFF08886  6626              mov.l   #2, r6
  FFF08888  F5570E            btst    #7, 0Eh[r5].b
  FFF0888B  3B8C00            bne.w   loc_FFF08917  ; XREF OUT: 0xFFF08917:loc_FFF08917
  FFF0888E  B3D9              movu.b  0Fh[r5], r1
  FFF08890  64F1              and     #0Fh, r1
  FFF08892  05E75B00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF08896  6111              cmp     #1, r1
  FFF08898  3B7F00            bne.w   loc_FFF08917  ; XREF OUT: 0xFFF08917:loc_FFF08917
  FFF0889B  5B7F              movu.b  r7, r15
  FFF0889D  611F              cmp     #1, r15
  FFF0889F  2114              bne.b   loc_FFF088B3  ; XREF OUT: 0xFFF088B3:loc_FFF088B3
  FFF088A1  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF088A7  B0C5              movu.b  2[r4], r5
  FFF088A9  7555FF            cmp     #-1, r5
  FFF088AC  1F                bne.s   loc_FFF088B3  ; XREF OUT: 0xFFF088B3:loc_FFF088B3
  FFF088AD  05B0F400          bsr.a   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF088B1  2E64              bra.b   loc_FFF08915  ; XREF OUT: 0xFFF08915:loc_FFF08915
loc_FFF088B3:
  ; XREF IN: 0xFFF0889F(Code_Near_Jump), 0xFFF088AC(Code_Near_Jump)
  FFF088B3  FB72A2A80000      mov.l   #byte_A8A2, r7  ; XREF OUT: 0x0000A8A2:byte_A8A2
  FFF088B9  447F              cmp     [r7], r15
  FFF088BB  2A5C              bgt.b   loc_FFF08917  ; XREF OUT: 0xFFF08917:loc_FFF08917
  FFF088BD  FB62A1A80000      mov.l   #byte_A8A1, r6  ; XREF OUT: 0x0000A8A1:byte_A8A1
  FFF088C3  5863              movu.b  [r6], r3
  FFF088C5  6601              mov.l   #0, r1
  FFF088C7  FB42C5890000      mov.l   #byte_89C5, r4  ; XREF OUT: 0x000089C5:byte_89C5
  FFF088CD  2E1B              bra.b   loc_FFF088E8  ; XREF OUT: 0xFFF088E8:loc_FFF088E8
loc_FFF088CF:
  ; XREF IN: 0xFFF088EA(Code_Near_Jump)
  FFF088CF  5845              movu.b  [r4], r5
  FFF088D1  FB225FA80000      mov.l   #byte_A85F, r2  ; XREF OUT: 0x0000A85F:byte_A85F
  FFF088D7  FE0325            mov.b   r5, [r3, r2]
  FFF088DA  6213              add     #1, r3
  FFF088DC  5B33              movu.b  r3, r3
  FFF088DE  755341            cmp     #41h, r3 ; 'A'
  FFF088E1  1B                bne.s   loc_FFF088E4  ; XREF OUT: 0xFFF088E4:loc_FFF088E4
  FFF088E2  6603              mov.l   #0, r3
loc_FFF088E4:
  ; XREF IN: 0xFFF088E1(Code_Near_Jump)
  FFF088E4  6211              add     #1, r1
  FFF088E6  6214              add     #1, r4
loc_FFF088E8:
  ; XREF IN: 0xFFF088CD(Code_Near_Jump)
  FFF088E8  47F1              cmp     r15, r1
  FFF088EA  29E5              blt.b   loc_FFF088CF  ; XREF OUT: 0xFFF088CF:loc_FFF088CF
  FFF088EC  FB22A0A80000      mov.l   #byte_A8A0, r2  ; XREF OUT: 0x0000A8A0:byte_A8A0
  FFF088F2  5825              movu.b  [r2], r5
  FFF088F4  713401            add     #1, r3, r4
  FFF088F7  C363              mov.b   r3, [r6]
  FFF088F9  FF0245            sub     r4, r5, r2
  FFF088FC  4753              cmp     r5, r3
  FFF088FE  2908              blt.b   loc_FFF08906  ; XREF OUT: 0xFFF08906:loc_FFF08906
  FFF08900  712541            add     #41h, r2, r5 ; 'A'
  FFF08903  C375              mov.b   r5, [r7]
  FFF08905  0B                bra.s   loc_FFF08908  ; XREF OUT: 0xFFF08908:loc_FFF08908
loc_FFF08906:
  ; XREF IN: 0xFFF088FE(Code_Near_Jump)
  FFF08906  C372              mov.b   r2, [r7]
loc_FFF08908:
  ; XREF IN: 0xFFF08905(Code_Near_Jump)
  FFF08908  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF0890E  F457              btst    #7, [r5].b
  FFF08910  1D                bne.s   loc_FFF08915  ; XREF OUT: 0xFFF08915:loc_FFF08915
  FFF08911  0516F300          bsr.a   sub_FFF17C27  ; XREF OUT: 0xFFF17C27:sub_FFF17C27
loc_FFF08915:
  ; XREF IN: 0xFFF088B1(Code_Near_Jump), 0xFFF08910(Code_Near_Jump)
  FFF08915  6606              mov.l   #0, r6
loc_FFF08917:
  ; XREF IN: 0xFFF0888B(Code_Near_Jump), 0xFFF08898(Code_Near_Jump), 0xFFF088BB(Code_Near_Jump)
  FFF08917  EF61              mov.l   r6, r1
  FFF08919  3F6702            rtsd    #8, r6-r7
