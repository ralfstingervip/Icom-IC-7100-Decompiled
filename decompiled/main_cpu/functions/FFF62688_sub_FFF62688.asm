; ============================================================================
; Function: sub_FFF62688
; Address:  0xFFF62688 - 0xFFF626F8 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64674 (sub_FFF6462B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF62664 (sub_FFF62664) [Code_Near_Call]
; ============================================================================

sub_FFF62688:
  ; XREF IN: 0xFFF64674(Code_Near_Call)
  FFF62688  6E68              pushm   r6-r8
  FFF6268A  EF18              mov.l   r1, r8
  FFF6268C  EF21              mov.l   r2, r1
  FFF6268E  EF26              mov.l   r2, r6
  FFF62690  39DFFF            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF62693  6617              mov.l   #1, r7
  FFF62695  6246              add     #4, r6
  FFF62697  755110            cmp     #10h, r1
  FFF6269A  2357              bltu.b  loc_FFF626F1  ; XREF OUT: 0xFFF626F1:loc_FFF626F1
  FFF6269C  EF61              mov.l   r6, r1
  FFF6269E  39C6FF            bsr.w   sub_FFF62664  ; XREF OUT: 0xFFF62664:sub_FFF62664
  FFF626A1  6226              add     #2, r6
  FFF626A3  6111              cmp     #1, r1
  FFF626A5  214C              bne.b   loc_FFF626F1  ; XREF OUT: 0xFFF626F1:loc_FFF626F1
  FFF626A7  EF61              mov.l   r6, r1
  FFF626A9  39BBFF            bsr.w   sub_FFF62664  ; XREF OUT: 0xFFF62664:sub_FFF62664
  FFF626AC  6226              add     #2, r6
  FFF626AE  6111              cmp     #1, r1
  FFF626B0  2141              bne.b   loc_FFF626F1  ; XREF OUT: 0xFFF626F1:loc_FFF626F1
  FFF626B2  EF61              mov.l   r6, r1
  FFF626B4  39BBFF            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF626B7  6246              add     #4, r6
  FFF626B9  7601401F          cmp     #1F40h, r1
  FFF626BD  1D                bne.s   loc_FFF626C2  ; XREF OUT: 0xFFF626C2:loc_FFF626C2
  FFF626BE  F88400            mov.b   #0, [r8]
  FFF626C1  0B                bra.s   loc_FFF626C4  ; XREF OUT: 0xFFF626C4:loc_FFF626C4
loc_FFF626C2:
  ; XREF IN: 0xFFF626BD(Code_Near_Jump)
  FFF626C2  6607              mov.l   #0, r7
loc_FFF626C4:
  ; XREF IN: 0xFFF626C1(Code_Near_Jump)
  FFF626C4  6107              cmp     #0, r7
  FFF626C6  200F              beq.b   loc_FFF626D5  ; XREF OUT: 0xFFF626D5:loc_FFF626D5
  FFF626C8  EF61              mov.l   r6, r1
  FFF626CA  39A5FF            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF626CD  6246              add     #4, r6
  FFF626CF  7601803E          cmp     #3E80h, r1
  FFF626D3  211E              bne.b   loc_FFF626F1  ; XREF OUT: 0xFFF626F1:loc_FFF626F1
loc_FFF626D5:
  ; XREF IN: 0xFFF626C6(Code_Near_Jump)
  FFF626D5  6107              cmp     #0, r7
  FFF626D7  200D              beq.b   loc_FFF626E4  ; XREF OUT: 0xFFF626E4:loc_FFF626E4
  FFF626D9  EF61              mov.l   r6, r1
  FFF626DB  3989FF            bsr.w   sub_FFF62664  ; XREF OUT: 0xFFF62664:sub_FFF62664
  FFF626DE  6226              add     #2, r6
  FFF626E0  6121              cmp     #2, r1
  FFF626E2  210F              bne.b   loc_FFF626F1  ; XREF OUT: 0xFFF626F1:loc_FFF626F1
loc_FFF626E4:
  ; XREF IN: 0xFFF626D7(Code_Near_Jump)
  FFF626E4  6107              cmp     #0, r7
  FFF626E6  200D              beq.b   loc_FFF626F3  ; XREF OUT: 0xFFF626F3:loc_FFF626F3
  FFF626E8  EF61              mov.l   r6, r1
  FFF626EA  397AFF            bsr.w   sub_FFF62664  ; XREF OUT: 0xFFF62664:sub_FFF62664
  FFF626ED  755110            cmp     #10h, r1
  FFF626F0  13                beq.s   loc_FFF626F3  ; XREF OUT: 0xFFF626F3:loc_FFF626F3
loc_FFF626F1:
  ; XREF IN: 0xFFF6269A(Code_Near_Jump), 0xFFF626A5(Code_Near_Jump), 0xFFF626B0(Code_Near_Jump), 0xFFF626D3(Code_Near_Jump), 0xFFF626E2(Code_Near_Jump)
  FFF626F1  6607              mov.l   #0, r7
loc_FFF626F3:
  ; XREF IN: 0xFFF626E6(Code_Near_Jump), 0xFFF626F0(Code_Near_Jump)
  FFF626F3  EF71              mov.l   r7, r1
  FFF626F5  3F6803            rtsd    #0Ch, r6-r8
