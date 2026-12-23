; ============================================================================
; Function: sub_FFF6CF6F
; Address:  0xFFF6CF6F - 0xFFF6D10D (size=414 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0EE7F (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EEEA (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF6FF7A (sub_FFF6FF4C) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF6CCAF (sub_FFF6CCAF) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF6CCDE (sub_FFF6CCDE) [Code_Near_Call]
;   -> 0xFFF6CDD5 (sub_FFF6CDD5) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F5A2: '---.---.---'
; ============================================================================

sub_FFF6CF6F:
  ; XREF IN: 0xFFF0EE7F(Code_Near_Call), 0xFFF0EEEA(Code_Near_Call), 0xFFF6FF7A(Code_Near_Jump)
  FFF6CF6F  6E68              pushm   r6-r8
  FFF6CF71  7100D0            add     #-30h, sp, sp
  FFF6CF74  FB4207C40000      mov.l   #byte_C407, r4  ; XREF OUT: 0x0000C407:byte_C407
  FFF6CF7A  594529            movu.b  29h[r4], r5
  FFF6CF7D  5B18              movu.b  r1, r8
  FFF6CF7F  6105              cmp     #0, r5
  FFF6CF81  3A8901            beq.w   loc_FFF6D10A  ; XREF OUT: 0xFFF6D10A:loc_FFF6D10A
  FFF6CF84  5845              movu.b  [r4], r5
  FFF6CF86  6105              cmp     #0, r5
  FFF6CF88  3A8201            beq.w   loc_FFF6D10A  ; XREF OUT: 0xFFF6D10A:loc_FFF6D10A
  FFF6CF8B  3924FD            bsr.w   sub_FFF6CCAF  ; XREF OUT: 0xFFF6CCAF:sub_FFF6CCAF
  FFF6CF8E  EF06              mov.l   sp, r6
  FFF6CF90  710701            add     #30h+var_2F, sp, r7
  FFF6CF93  6101              cmp     #0, r1
  FFF6CF95  1A                bne.s   loc_FFF6CF9F  ; XREF OUT: 0xFFF6CF9F:loc_FFF6CF9F
  FFF6CF96  F8640D            mov.b   #0Dh, [r6]
  FFF6CF99  F8740A            mov.b   #0Ah, [r7]
  FFF6CF9C  717601            add     #1, r7, r6
loc_FFF6CF9F:
  ; XREF IN: 0xFFF6CF95(Code_Near_Jump)
  FFF6CF9F  75453C            mov.l   #3Ch, r5 ; '<'
  FFF6CFA2  FD2065            mov.b   r5, [r6+]
  FFF6CFA5  FB229FF5F9FF      mov.l   #unk_FFF9F59F, r2  ; XREF OUT: 0xFFF9F59F:unk_FFF9F59F
  FFF6CFAB  6108              cmp     #0, r8
  FFF6CFAD  17                beq.s   loc_FFF6CFB4  ; XREF OUT: 0xFFF6CFB4:loc_FFF6CFB4
  FFF6CFAE  FB229CF5F9FF      mov.l   #aTx_1, r2; "TX"  ; XREF OUT: 0xFFF9F59C:aTx_1
loc_FFF6CFB4:
  ; XREF IN: 0xFFF6CFAD(Code_Near_Jump)
  FFF6CFB4  EF61              mov.l   r6, r1
  FFF6CFB6  0551DBFA          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF6CFBA  F81420            mov.b   #20h, [r1] ; ' '
  FFF6CFBD  FB4207C40000      mov.l   #byte_C407, r4  ; XREF OUT: 0x0000C407:byte_C407
  FFF6CFC3  B0C5              movu.b  2[r4], r5
  FFF6CFC5  711601            add     #1, r1, r6
  FFF6CFC8  6105              cmp     #0, r5
  FFF6CFCA  3A2201            beq.w   loc_FFF6D0EC  ; XREF OUT: 0xFFF6D0EC:loc_FFF6D0EC
  FFF6CFCD  6108              cmp     #0, r8
  FFF6CFCF  10                beq.s   loc_FFF6CFD7  ; XREF OUT: 0xFFF6CFD7:loc_FFF6CFD7
  FFF6CFD0  05E026FD          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF6CFD4  EF14              mov.l   r1, r4
  FFF6CFD6  09                bra.s   loc_FFF6CFDF  ; XREF OUT: 0xFFF6CFDF:loc_FFF6CFDF
loc_FFF6CFD7:
  ; XREF IN: 0xFFF6CFCF(Code_Near_Jump)
  FFF6CFD7  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF6CFDD  EC54              mov.l   [r5], r4
loc_FFF6CFDF:
  ; XREF IN: 0xFFF6CFD6(Code_Near_Jump)
  FFF6CFDF  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF6CFE5  F457              btst    #7, [r5].b
  FFF6CFE7  2013              beq.b   loc_FFF6CFFA  ; XREF OUT: 0xFFF6CFFA:loc_FFF6CFFA
  FFF6CFE9  FB22A2F5F9FF      mov.l   #asc_FFF9F5A2, r2; "---.---.---"  ; XREF OUT: 0xFFF9F5A2:asc_FFF9F5A2
  FFF6CFEF  EF61              mov.l   r6, r1
  FFF6CFF1  0516DBFA          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF6CFF5  EF16              mov.l   r1, r6
  FFF6CFF7  38EC00            bra.w   loc_FFF6D0E3  ; XREF OUT: 0xFFF6D0E3:loc_FFF6D0E3
loc_FFF6CFFA:
  ; XREF IN: 0xFFF6CFE7(Code_Near_Jump)
  FFF6CFFA  FB2200E1F505      mov.l   #5F5E100h, r2
  FFF6D000  716301            add     #1, r6, r3
  FFF6D003  4724              cmp     r2, r4
  FFF6D005  2318              bltu.b  loc_FFF6D01D  ; XREF OUT: 0xFFF6D01D:loc_FFF6D01D
  FFF6D007  EF45              mov.l   r4, r5
  FFF6D009  FC2725            divu    r2, r5
  FFF6D00C  715530            add     #30h, r5, r5 ; '0'
  FFF6D00F  C365              mov.b   r5, [r6]
  FFF6D011  EF45              mov.l   r4, r5
  FFF6D013  FC2725            divu    r2, r5
  FFF6D016  4F25              mul     r2, r5
  FFF6D018  4354              sub     r5, r4
  FFF6D01A  EF36              mov.l   r3, r6
  FFF6D01C  0E                bra.s   loc_FFF6D022  ; XREF OUT: 0xFFF6D022:loc_FFF6D022
loc_FFF6D01D:
  ; XREF IN: 0xFFF6D005(Code_Near_Jump)
  FFF6D01D  F86420            mov.b   #20h, [r6] ; ' '
  FFF6D020  EF36              mov.l   r3, r6
loc_FFF6D022:
  ; XREF IN: 0xFFF6D01C(Code_Near_Jump)
  FFF6D022  FB3280969800      mov.l   #989680h, r3
  FFF6D028  716701            add     #1, r6, r7
  FFF6D02B  4734              cmp     r3, r4
  FFF6D02D  2316              bltu.b  loc_FFF6D043  ; XREF OUT: 0xFFF6D043:loc_FFF6D043
  FFF6D02F  EF45              mov.l   r4, r5
  FFF6D031  FC2735            divu    r3, r5
  FFF6D034  715530            add     #30h, r5, r5 ; '0'
  FFF6D037  C365              mov.b   r5, [r6]
  FFF6D039  EF45              mov.l   r4, r5
  FFF6D03B  FC2735            divu    r3, r5
  FFF6D03E  4F35              mul     r3, r5
  FFF6D040  4354              sub     r5, r4
  FFF6D042  0C                bra.s   loc_FFF6D046  ; XREF OUT: 0xFFF6D046:loc_FFF6D046
loc_FFF6D043:
  ; XREF IN: 0xFFF6D02D(Code_Near_Jump)
  FFF6D043  F86420            mov.b   #20h, [r6] ; ' '
loc_FFF6D046:
  ; XREF IN: 0xFFF6D042(Code_Near_Jump)
  FFF6D046  EF45              mov.l   r4, r5
  FFF6D048  FB3E40420F        mov.l   #byte_F4240, r3  ; XREF OUT: 0x000F4240:byte_F4240
  FFF6D04D  FC2735            divu    r3, r5
  FFF6D050  754130            mov.l   #30h, r1 ; '0'
  FFF6D053  4B15              add     r1, r5
  FFF6D055  C375              mov.b   r5, [r7]
  FFF6D057  EF45              mov.l   r4, r5
  FFF6D059  FC2735            divu    r3, r5
  FFF6D05C  4F35              mul     r3, r5
  FFF6D05E  4354              sub     r5, r4
  FFF6D060  EF45              mov.l   r4, r5
  FFF6D062  FB3EA08601        mov.l   #byte_186A0, r3  ; XREF OUT: 0x000186A0:byte_186A0
  FFF6D067  FC2735            divu    r3, r5
  FFF6D06A  75422E            mov.l   #2Eh, r2 ; '.'
  FFF6D06D  717601            add     #1, r7, r6
  FFF6D070  FD2062            mov.b   r2, [r6+]
  FFF6D073  4B15              add     r1, r5
  FFF6D075  FD2065            mov.b   r5, [r6+]
  FFF6D078  EF45              mov.l   r4, r5
  FFF6D07A  FC2735            divu    r3, r5
  FFF6D07D  4F35              mul     r3, r5
  FFF6D07F  4354              sub     r5, r4
  FFF6D081  EF45              mov.l   r4, r5
  FFF6D083  FB3A1027          mov.l   #2710h, r3
  FFF6D087  FC2735            divu    r3, r5
  FFF6D08A  4B15              add     r1, r5
  FFF6D08C  FD2065            mov.b   r5, [r6+]
  FFF6D08F  EF45              mov.l   r4, r5
  FFF6D091  FC2735            divu    r3, r5
  FFF6D094  4F35              mul     r3, r5
  FFF6D096  4354              sub     r5, r4
  FFF6D098  EF45              mov.l   r4, r5
  FFF6D09A  FB3AE803          mov.l   #3E8h, r3
  FFF6D09E  FC2735            divu    r3, r5
  FFF6D0A1  4B15              add     r1, r5
  FFF6D0A3  FD2065            mov.b   r5, [r6+]
  FFF6D0A6  EF45              mov.l   r4, r5
  FFF6D0A8  FC2735            divu    r3, r5
  FFF6D0AB  4F35              mul     r3, r5
  FFF6D0AD  4354              sub     r5, r4
  FFF6D0AF  EF45              mov.l   r4, r5
  FFF6D0B1  FD749564          divu    #64h, r5 ; 'd'
  FFF6D0B5  FD2062            mov.b   r2, [r6+]
  FFF6D0B8  4B15              add     r1, r5
  FFF6D0BA  FD2065            mov.b   r5, [r6+]
  FFF6D0BD  EF45              mov.l   r4, r5
  FFF6D0BF  FD749564          divu    #64h, r5 ; 'd'
  FFF6D0C3  751564            mul     #64h, r5 ; 'd'
  FFF6D0C6  4354              sub     r5, r4
  FFF6D0C8  EF45              mov.l   r4, r5
  FFF6D0CA  66A2              mov.l   #0Ah, r2
  FFF6D0CC  FC2725            divu    r2, r5
  FFF6D0CF  4B15              add     r1, r5
  FFF6D0D1  FD2065            mov.b   r5, [r6+]
  FFF6D0D4  EF45              mov.l   r4, r5
  FFF6D0D6  FC2725            divu    r2, r5
  FFF6D0D9  4F25              mul     r2, r5
  FFF6D0DB  FF0354            sub     r5, r4, r3
  FFF6D0DE  4B13              add     r1, r3
  FFF6D0E0  FD2063            mov.b   r3, [r6+]
loc_FFF6D0E3:
  ; XREF IN: 0xFFF6CFF7(Code_Near_Jump)
  FFF6D0E3  754520            mov.l   #20h, r5 ; ' '
  FFF6D0E6  FD2065            mov.b   r5, [r6+]
  FFF6D0E9  FD2065            mov.b   r5, [r6+]
loc_FFF6D0EC:
  ; XREF IN: 0xFFF6CFCA(Code_Near_Jump)
  FFF6D0EC  EF61              mov.l   r6, r1
  FFF6D0EE  39F0FB            bsr.w   sub_FFF6CCDE  ; XREF OUT: 0xFFF6CCDE:sub_FFF6CCDE
  FFF6D0F1  F8143E            mov.b   #3Eh, [r1] ; '>'
  FFF6D0F4  6211              add     #1, r1
  FFF6D0F6  66D5              mov.l   #0Dh, r5
  FFF6D0F8  FD2015            mov.b   r5, [r1+]
  FFF6D0FB  66A2              mov.l   #0Ah, r2
  FFF6D0FD  FD2012            mov.b   r2, [r1+]
  FFF6D100  FF0201            sub     sp, r1, r2
  FFF6D103  EF01              mov.l   sp, r1
  FFF6D105  6623              mov.l   #2, r3
  FFF6D107  39CEFC            bsr.w   sub_FFF6CDD5  ; XREF OUT: 0xFFF6CDD5:sub_FFF6CDD5
loc_FFF6D10A:
  ; XREF IN: 0xFFF6CF81(Code_Near_Jump), 0xFFF6CF88(Code_Near_Jump)
  FFF6D10A  3F680F            rtsd    #3Ch, r6-r8
