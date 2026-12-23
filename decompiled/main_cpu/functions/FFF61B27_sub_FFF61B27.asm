; ============================================================================
; Function: sub_FFF61B27
; Address:  0xFFF61B27 - 0xFFF61C24 (size=253 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF61C6D (sub_FFF61C24) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF619E4 (sub_FFF619E4) [Code_Near_Call]
;   -> 0xFFF61A7F (sub_FFF61A7F) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F078: 'INFO'
;   0xFFF9F07D: 'INAM'
;   0xFFF9F082: 'ICMT'
; ============================================================================

sub_FFF61B27:
  ; XREF IN: 0xFFF61C6D(Code_Near_Call)
  FFF61B27  6E6D              pushm   r6-r13
  FFF61B29  EF1D              mov.l   r1, r13
  FFF61B2B  EF21              mov.l   r2, r1
  FFF61B2D  EF28              mov.l   r2, r8
  FFF61B2F  39400B            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF61B32  660C              mov.l   #0, r12
  FFF61B34  EF19              mov.l   r1, r9
  FFF61B36  6248              add     #4, r8
  FFF61B38  6141              cmp     #4, r1
  FFF61B3A  2205              bgeu.b  loc_FFF61B3F  ; XREF OUT: 0xFFF61B3F:loc_FFF61B3F
  FFF61B3C  38E300            bra.w   loc_FFF61C1F  ; XREF OUT: 0xFFF61C1F:loc_FFF61C1F
loc_FFF61B3F:
  ; XREF IN: 0xFFF61B3A(Code_Near_Jump)
  FFF61B3F  FB2278F0F9FF      mov.l   #aInfo, r2; "INFO"  ; XREF OUT: 0xFFF9F078:aInfo
  FFF61B45  6643              mov.l   #4, r3
  FFF61B47  EF81              mov.l   r8, r1
  FFF61B49  05B29A01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61B4D  6101              cmp     #0, r1
  FFF61B4F  3BD000            bne.w   loc_FFF61C1F  ; XREF OUT: 0xFFF61C1F:loc_FFF61C1F
  FFF61B52  EFD1              mov.l   r13, r1
  FFF61B54  FB226CCEF9FF      mov.l   #(aM_5+9), r2; "         "  ; XREF OUT: 0xFFF9CE6C
  FFF61B5A  754387            mov.l   #-79h, r3
  FFF61B5D  6049              sub     #4, r9
  FFF61B5F  6248              add     #4, r8
  FFF61B61  7F8F              smovf
  FFF61B63  FB7231CEF9FF      mov.l   #(aFmtDatalistic7+0Ch), r7; "IC-7100 Voice Recorder Data"  ; XREF OUT: 0xFFF9CE31
loc_FFF61B69:
  ; XREF IN: 0xFFF61BF0(Code_Near_Jump), 0xFFF61BF8(Code_Near_Jump), 0xFFF61C1C(Code_Near_Jump)
  FFF61B69  6189              cmp     #8, r9
  FFF61B6B  2205              bgeu.b  loc_FFF61B70  ; XREF OUT: 0xFFF61B70:loc_FFF61B70
  FFF61B6D  38B200            bra.w   loc_FFF61C1F  ; XREF OUT: 0xFFF61C1F:loc_FFF61C1F
loc_FFF61B70:
  ; XREF IN: 0xFFF61B6B(Code_Near_Jump)
  FFF61B70  FB227DF0F9FF      mov.l   #aInam, r2; "INAM"  ; XREF OUT: 0xFFF9F07D:aInam
  FFF61B76  6643              mov.l   #4, r3
  FFF61B78  EF81              mov.l   r8, r1
  FFF61B7A  05819A01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61B7E  718A04            add     #4, r8, r10
  FFF61B81  719BFC            add     #-4, r9, r11
  FFF61B84  6101              cmp     #0, r1
  FFF61B86  213D              bne.b   loc_FFF61BC3  ; XREF OUT: 0xFFF61BC3:loc_FFF61BC3
  FFF61B88  EFA1              mov.l   r10, r1
  FFF61B8A  39E50A            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF61B8D  6211              add     #1, r1
  FFF61B8F  FD8116            shlr    #1, r1, r6
  FFF61B92  6C16              shll    #1, r6
  FFF61B94  71B9FC            add     #-4, r11, r9
  FFF61B97  71A804            add     #4, r10, r8
  FFF61B9A  4769              cmp     r6, r9
  FFF61B9C  2327              bltu.b  loc_FFF61BC3  ; XREF OUT: 0xFFF61BC3:loc_FFF61BC3
  FFF61B9E  75431B            mov.l   #1Bh, r3
  FFF61BA1  EF81              mov.l   r8, r1
  FFF61BA3  EF72              mov.l   r7, r2
  FFF61BA5  05569A01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61BA9  6101              cmp     #0, r1
  FFF61BAB  19                bne.s   loc_FFF61BB4  ; XREF OUT: 0xFFF61BB4:loc_FFF61BB4
  FFF61BAC  755646            cmp     #46h, r6 ; 'F'
  FFF61BAF  2305              bltu.b  loc_FFF61BB4  ; XREF OUT: 0xFFF61BB4:loc_FFF61BB4
  FFF61BB1  661C              mov.l   #1, r12
  FFF61BB3  0D                bra.s   loc_FFF61BB8  ; XREF OUT: 0xFFF61BB8:loc_FFF61BB8
loc_FFF61BB4:
  ; XREF IN: 0xFFF61BAB(Code_Near_Jump), 0xFFF61BAF(Code_Near_Jump)
  FFF61BB4  610C              cmp     #0, r12
  FFF61BB6  200D              beq.b   loc_FFF61BC3  ; XREF OUT: 0xFFF61BC3:loc_FFF61BC3
loc_FFF61BB8:
  ; XREF IN: 0xFFF61BB3(Code_Near_Jump)
  FFF61BB8  EFD2              mov.l   r13, r2
  FFF61BBA  EF81              mov.l   r8, r1
  FFF61BBC  3928FE            bsr.w   sub_FFF619E4  ; XREF OUT: 0xFFF619E4:sub_FFF619E4
  FFF61BBF  4B68              add     r6, r8
  FFF61BC1  4369              sub     r6, r9
loc_FFF61BC3:
  ; XREF IN: 0xFFF61B86(Code_Near_Jump), 0xFFF61B9C(Code_Near_Jump), 0xFFF61BB6(Code_Near_Jump)
  FFF61BC3  FB2282F0F9FF      mov.l   #aIcmt, r2; "ICMT"  ; XREF OUT: 0xFFF9F082:aIcmt
  FFF61BC9  6643              mov.l   #4, r3
  FFF61BCB  EF81              mov.l   r8, r1
  FFF61BCD  052E9A01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61BD1  718B04            add     #4, r8, r11
  FFF61BD4  719AF8            add     #-8, r9, r10
  FFF61BD7  6101              cmp     #0, r1
  FFF61BD9  212B              bne.b   loc_FFF61C04  ; XREF OUT: 0xFFF61C04:loc_FFF61C04
  FFF61BDB  EFB1              mov.l   r11, r1
  FFF61BDD  39920A            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF61BE0  6211              add     #1, r1
  FFF61BE2  FD8116            shlr    #1, r1, r6
  FFF61BE5  6C16              shll    #1, r6
  FFF61BE7  EFA9              mov.l   r10, r9
  FFF61BE9  71B804            add     #4, r11, r8
  FFF61BEC  476A              cmp     r6, r10
  FFF61BEE  2205              bgeu.b  loc_FFF61BF3  ; XREF OUT: 0xFFF61BF3:loc_FFF61BF3
  FFF61BF0  3879FF            bra.w   loc_FFF61B69  ; XREF OUT: 0xFFF61B69:loc_FFF61B69
loc_FFF61BF3:
  ; XREF IN: 0xFFF61BEE(Code_Near_Jump)
  FFF61BF3  75565E            cmp     #5Eh, r6 ; '^'
  FFF61BF6  2205              bgeu.b  loc_FFF61BFB  ; XREF OUT: 0xFFF61BFB:loc_FFF61BFB
  FFF61BF8  3871FF            bra.w   loc_FFF61B69  ; XREF OUT: 0xFFF61B69:loc_FFF61B69
loc_FFF61BFB:
  ; XREF IN: 0xFFF61BF6(Code_Near_Jump)
  FFF61BFB  EFD2              mov.l   r13, r2
  FFF61BFD  EF81              mov.l   r8, r1
  FFF61BFF  3980FE            bsr.w   sub_FFF61A7F  ; XREF OUT: 0xFFF61A7F:sub_FFF61A7F
  FFF61C02  2E15              bra.b   loc_FFF61C17  ; XREF OUT: 0xFFF61C17:loc_FFF61C17
loc_FFF61C04:
  ; XREF IN: 0xFFF61BD9(Code_Near_Jump)
  FFF61C04  EFB1              mov.l   r11, r1
  FFF61C06  39690A            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF61C09  6211              add     #1, r1
  FFF61C0B  FD8116            shlr    #1, r1, r6
  FFF61C0E  6C16              shll    #1, r6
  FFF61C10  71B804            add     #4, r11, r8
  FFF61C13  476A              cmp     r6, r10
  FFF61C15  230A              bltu.b  loc_FFF61C1F  ; XREF OUT: 0xFFF61C1F:loc_FFF61C1F
loc_FFF61C17:
  ; XREF IN: 0xFFF61C02(Code_Near_Jump)
  FFF61C17  FF096A            sub     r6, r10, r9
  FFF61C1A  4B68              add     r6, r8
  FFF61C1C  384DFF            bra.w   loc_FFF61B69  ; XREF OUT: 0xFFF61B69:loc_FFF61B69
loc_FFF61C1F:
  ; XREF IN: 0xFFF61B3C(Code_Near_Jump), 0xFFF61B4F(Code_Near_Jump), 0xFFF61B6D(Code_Near_Jump), 0xFFF61C15(Code_Near_Jump)
  FFF61C1F  EFC1              mov.l   r12, r1
  FFF61C21  3F6D08            rtsd    #20h, r6-r13
