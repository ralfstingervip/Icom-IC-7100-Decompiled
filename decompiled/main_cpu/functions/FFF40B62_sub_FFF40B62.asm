; ============================================================================
; Function: sub_FFF40B62
; Address:  0xFFF40B62 - 0xFFF40C00 (size=158 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF407B5 (isr_vec_127) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF41013 (sub_FFF41013) [Code_Near_Call]
;   -> 0xFFF40F69 (sub_FFF40F69) [Code_Near_Call]
;   -> 0xFFF40DBD (sub_FFF40DBD) [Code_Near_Call]
;   -> 0xFFF40F96 (sub_FFF40F96) [Code_Near_Call]
;   -> 0xFFF40C00 (sub_FFF40C00) [Code_Near_Call]
;   -> 0xFFF40F54 (sub_FFF40F54) [Code_Near_Call]
;   -> 0xFFF40D28 (sub_FFF40D28) [Code_Near_Call]
; ============================================================================

sub_FFF40B62:
  ; XREF IN: 0xFFF407B5(Code_Near_Call)
  FFF40B62  7EA6              push.l  r6
  FFF40B64  FB32340A0000      mov.l   #byte_A34, r3  ; XREF OUT: 0x00000A34:byte_A34
  FFF40B6A  593555            movu.b  55h[r3], r5
  FFF40B6D  CF16              mov.b   r1, r6
  FFF40B6F  6115              cmp     #1, r5
  FFF40B71  15                beq.s   loc_FFF40B76  ; XREF OUT: 0xFFF40B76:loc_FFF40B76
  FFF40B72  6175              cmp     #7, r5
  FFF40B74  214F              bne.b   loc_FFF40BC3  ; XREF OUT: 0xFFF40BC3:loc_FFF40BC3
loc_FFF40B76:
  ; XREF IN: 0xFFF40B71(Code_Near_Jump)
  FFF40B76  EF61              mov.l   r6, r1
  FFF40B78  399B04            bsr.w   sub_FFF41013  ; XREF OUT: 0xFFF41013:sub_FFF41013
  FFF40B7B  FB32340A0000      mov.l   #byte_A34, r3  ; XREF OUT: 0x00000A34:byte_A34
  FFF40B81  593550            movu.b  50h[r3], r5
  FFF40B84  7555DF            cmp     #-21h, r5
  FFF40B87  2807              bge.b   loc_FFF40B8E  ; XREF OUT: 0xFFF40B8E:loc_FFF40B8E
  FFF40B89  6215              add     #1, r5
  FFF40B8B  C73550            mov.b   r5, 50h[r3]
loc_FFF40B8E:
  ; XREF IN: 0xFFF40B87(Code_Near_Jump)
  FFF40B8E  593555            movu.b  55h[r3], r5
  FFF40B91  6175              cmp     #7, r5
  FFF40B93  210D              bne.b   loc_FFF40BA0  ; XREF OUT: 0xFFF40BA0:loc_FFF40BA0
  FFF40B95  593550            movu.b  50h[r3], r5
  FFF40B98  7555DE            cmp     #-22h, r5
  FFF40B9B  1D                bne.s   loc_FFF40BA0  ; XREF OUT: 0xFFF40BA0:loc_FFF40BA0
  FFF40B9C  F9345201          mov.b   #1, 52h[r3]
loc_FFF40BA0:
  ; XREF IN: 0xFFF40B93(Code_Near_Jump), 0xFFF40B9B(Code_Near_Jump)
  FFF40BA0  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF40BA6  B62C              movu.b  19h[r2], r4
  FFF40BA8  71251B            add     #1Bh, r2, r5
  FFF40BAB  FE0451            mov.b   r1, [r4, r5]
  FFF40BAE  6214              add     #1, r4
  FFF40BB0  5B44              movu.b  r4, r4
  FFF40BB2  755419            cmp     #19h, r4
  FFF40BB5  2904              blt.b   loc_FFF40BB9  ; XREF OUT: 0xFFF40BB9:loc_FFF40BB9
  FFF40BB7  6604              mov.l   #0, r4
loc_FFF40BB9:
  ; XREF IN: 0xFFF40BB5(Code_Near_Jump)
  FFF40BB9  45241A            cmp     1Ah[r2], r4
  FFF40BBC  2041              beq.b   loc_FFF40BFD  ; XREF OUT: 0xFFF40BFD:loc_FFF40BFD
  FFF40BBE  862C              mov.b   r4, 19h[r2]
  FFF40BC0  3F6601            rtsd    #4, r6-r6
loc_FFF40BC3:
  ; XREF IN: 0xFFF40B74(Code_Near_Jump)
  FFF40BC3  6125              cmp     #2, r5
  FFF40BC5  15                beq.s   loc_FFF40BCA  ; XREF OUT: 0xFFF40BCA:loc_FFF40BCA
  FFF40BC6  6185              cmp     #8, r5
  FFF40BC8  2127              bne.b   loc_FFF40BEF  ; XREF OUT: 0xFFF40BEF:loc_FFF40BEF
loc_FFF40BCA:
  ; XREF IN: 0xFFF40BC5(Code_Near_Jump)
  FFF40BCA  593456            movu.b  56h[r3], r4
  FFF40BCD  5935C8            movu.b  0C8h[r3], r5
  FFF40BD0  6214              add     #1, r4
  FFF40BD2  C73456            mov.b   r4, 56h[r3]
  FFF40BD5  6115              cmp     #1, r5
  FFF40BD7  210D              bne.b   loc_FFF40BE4  ; XREF OUT: 0xFFF40BE4:loc_FFF40BE4
  FFF40BD9  6414              and     #1, r4
  FFF40BDB  11                beq.s   loc_FFF40BE4  ; XREF OUT: 0xFFF40BE4:loc_FFF40BE4
  FFF40BDC  EF61              mov.l   r6, r1
  FFF40BDE  398B03            bsr.w   sub_FFF40F69  ; XREF OUT: 0xFFF40F69:sub_FFF40F69
  FFF40BE1  39DC01            bsr.w   sub_FFF40DBD  ; XREF OUT: 0xFFF40DBD:sub_FFF40DBD
loc_FFF40BE4:
  ; XREF IN: 0xFFF40BD7(Code_Near_Jump), 0xFFF40BDB(Code_Near_Jump)
  FFF40BE4  EF61              mov.l   r6, r1
  FFF40BE6  39B003            bsr.w   sub_FFF40F96  ; XREF OUT: 0xFFF40F96:sub_FFF40F96
  FFF40BE9  391700            bsr.w   sub_FFF40C00  ; XREF OUT: 0xFFF40C00:sub_FFF40C00
  FFF40BEC  3F6601            rtsd    #4, r6-r6
loc_FFF40BEF:
  ; XREF IN: 0xFFF40BC8(Code_Near_Jump)
  FFF40BEF  6135              cmp     #3, r5
  FFF40BF1  14                beq.s   loc_FFF40BF5  ; XREF OUT: 0xFFF40BF5:loc_FFF40BF5
  FFF40BF2  6145              cmp     #4, r5
  FFF40BF4  19                bne.s   loc_FFF40BFD  ; XREF OUT: 0xFFF40BFD:loc_FFF40BFD
loc_FFF40BF5:
  ; XREF IN: 0xFFF40BF1(Code_Near_Jump)
  FFF40BF5  EF61              mov.l   r6, r1
  FFF40BF7  395D03            bsr.w   sub_FFF40F54  ; XREF OUT: 0xFFF40F54:sub_FFF40F54
  FFF40BFA  392E01            bsr.w   sub_FFF40D28  ; XREF OUT: 0xFFF40D28:sub_FFF40D28
loc_FFF40BFD:
  ; XREF IN: 0xFFF40BBC(Code_Near_Jump), 0xFFF40BF4(Code_Near_Jump)
  FFF40BFD  3F6601            rtsd    #4, r6-r6
