; ============================================================================
; Function: sub_FFF2DEE2
; Address:  0xFFF2DEE2 - 0xFFF2DF2D (size=75 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2DF51 (sub_FFF2DF2D) [Code_Near_Call]
;   <- 0xFFF2E4C9 (sub_FFF2E41D) [Code_Near_Call]
;   <- 0xFFF2E565 (sub_FFF38DB3) [Code_Near_Call]
; ============================================================================

sub_FFF2DEE2:
  ; XREF IN: 0xFFF2DF51(Code_Near_Call), 0xFFF2E4C9(Code_Near_Call), 0xFFF2E565(Code_Near_Call)
  FFF2DEE2  6E68              pushm   r6-r8
  FFF2DEE4  EF27              mov.l   r2, r7
  FFF2DEE6  6602              mov.l   #0, r2
  FFF2DEE8  EF38              mov.l   r3, r8
  FFF2DEEA  754FD2            mov.l   #-2Eh, r15
  FFF2DEED  754611            mov.l   #11h, r6
  FFF2DEF0  5F11              movu.w  r1, r1
  FFF2DEF2  FB52DAC9F8FF      mov.l   #unk_FFF8C9DA, r5  ; XREF OUT: 0xFFF8C9DA:unk_FFF8C9DA
loc_FFF2DEF8:
  ; XREF IN: 0xFFF2DF15(Code_Near_Jump)
  FFF2DEF8  EF24              mov.l   r2, r4
  FFF2DEFA  6364              mul     #6, r4
  FFF2DEFC  FF2354            add     r5, r4, r3
  FFF2DEFF  06C431            cmp     [r3].uw, r1
  FFF2DF02  2016              beq.b   loc_FFF2DF18  ; XREF OUT: 0xFFF2DF18:loc_FFF2DF18
  FFF2DF04  715E02            add     #2, r5, r14
  FFF2DF07  4B4E              add     r4, r14
  FFF2DF09  06C4E1            cmp     [r14].uw, r1
  FFF2DF0C  200C              beq.b   loc_FFF2DF18  ; XREF OUT: 0xFFF2DF18:loc_FFF2DF18
  FFF2DF0E  6212              add     #1, r2
  FFF2DF10  5B22              movu.b  r2, r2
  FFF2DF12  755212            cmp     #12h, r2
  FFF2DF15  23E3              bltu.b  loc_FFF2DEF8  ; XREF OUT: 0xFFF2DEF8:loc_FFF2DEF8
  FFF2DF17  0E                bra.s   loc_FFF2DF1D  ; XREF OUT: 0xFFF2DF1D:loc_FFF2DF1D
loc_FFF2DF18:
  ; XREF IN: 0xFFF2DF02(Code_Near_Jump), 0xFFF2DF0C(Code_Near_Jump)
  FFF2DF18  5D3F01            movu.w  2[r3], r15
  FFF2DF1B  B136              movu.b  4[r3], r6
loc_FFF2DF1D:
  ; XREF IN: 0xFFF2DF17(Code_Near_Jump)
  FFF2DF1D  6107              cmp     #0, r7
  FFF2DF1F  13                beq.s   loc_FFF2DF22  ; XREF OUT: 0xFFF2DF22:loc_FFF2DF22
  FFF2DF20  D37F              mov.w   r15, [r7]
loc_FFF2DF22:
  ; XREF IN: 0xFFF2DF1F(Code_Near_Jump)
  FFF2DF22  6108              cmp     #0, r8
  FFF2DF24  16                beq.s   loc_FFF2DF2A  ; XREF OUT: 0xFFF2DF2A:loc_FFF2DF2A
  FFF2DF25  C386              mov.b   r6, [r8]
  FFF2DF27  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2DF2A:
  ; XREF IN: 0xFFF2DF24(Code_Near_Jump)
  FFF2DF2A  3F6803            rtsd    #0Ch, r6-r8
