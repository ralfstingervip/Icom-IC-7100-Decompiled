; ============================================================================
; Function: sub_FFF619E4
; Address:  0xFFF619E4 - 0xFFF61A7F (size=155 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF61BBC (sub_FFF61B27) [Code_Near_Call]
; ============================================================================

sub_FFF619E4:
  ; XREF IN: 0xFFF61BBC(Code_Near_Call)
  FFF619E4  6E69              pushm   r6-r9
  FFF619E6  6609              mov.l   #0, r9
  FFF619E8  71941D            add     #1Dh, r9, r4
  FFF619EB  4394              sub     r9, r4
  FFF619ED  EF27              mov.l   r2, r7
  FFF619EF  EF18              mov.l   r1, r8
  FFF619F1  EF21              mov.l   r2, r1
  FFF619F3  5B42              movu.b  r4, r2
  FFF619F5  66B3              mov.l   #0Bh, r3
  FFF619F7  4B82              add     r8, r2
  FFF619F9  FF2673            add     r7, r3, r6
  FFF619FC  7F87              smovu
  FFF619FE  EF92              mov.l   r9, r2
  FFF61A00  FF0136            sub     r3, r6, r1
  FFF61A03  7F88              sstr.b
  FFF61A05  719528            add     #28h, r9, r5 ; '('
  FFF61A08  4395              sub     r9, r5
  FFF61A0A  5B52              movu.b  r5, r2
  FFF61A0C  C7790A            mov.b   r9, 0Ah[r7]
  FFF61A0F  71710B            add     #0Bh, r7, r1
  FFF61A12  4B82              add     r8, r2
  FFF61A14  6673              mov.l   #7, r3
  FFF61A16  FF2613            add     r1, r3, r6
  FFF61A19  7F87              smovu
  FFF61A1B  EF92              mov.l   r9, r2
  FFF61A1D  FF0136            sub     r3, r6, r1
  FFF61A20  7F88              sstr.b
  FFF61A22  71952F            add     #2Fh, r9, r5 ; '/'
  FFF61A25  4395              sub     r9, r5
  FFF61A27  5B52              movu.b  r5, r2
  FFF61A29  C77911            mov.b   r9, 11h[r7]
  FFF61A2C  717112            add     #12h, r7, r1
  FFF61A2F  4B82              add     r8, r2
  FFF61A31  6633              mov.l   #3, r3
  FFF61A33  FF2613            add     r1, r3, r6
  FFF61A36  7F87              smovu
  FFF61A38  EF92              mov.l   r9, r2
  FFF61A3A  FF0136            sub     r3, r6, r1
  FFF61A3D  7F88              sstr.b
  FFF61A3F  719532            add     #32h, r9, r5 ; '2'
  FFF61A42  4395              sub     r9, r5
  FFF61A44  5B52              movu.b  r5, r2
  FFF61A46  C77914            mov.b   r9, 14h[r7]
  FFF61A49  717115            add     #15h, r7, r1
  FFF61A4C  4B82              add     r8, r2
  FFF61A4E  66B3              mov.l   #0Bh, r3
  FFF61A50  FF2613            add     r1, r3, r6
  FFF61A53  7F87              smovu
  FFF61A55  EF92              mov.l   r9, r2
  FFF61A57  FF0136            sub     r3, r6, r1
  FFF61A5A  7F88              sstr.b
  FFF61A5C  71953D            add     #3Dh, r9, r5 ; '='
  FFF61A5F  4395              sub     r9, r5
  FFF61A61  5B52              movu.b  r5, r2
  FFF61A63  C7791F            mov.b   r9, 1Fh[r7]
  FFF61A66  717120            add     #20h, r7, r1 ; ' '
  FFF61A69  4B82              add     r8, r2
  FFF61A6B  6693              mov.l   #9, r3
  FFF61A6D  FF2613            add     r1, r3, r6
  FFF61A70  7F87              smovu
  FFF61A72  EF92              mov.l   r9, r2
  FFF61A74  FF0136            sub     r3, r6, r1
  FFF61A77  7F88              sstr.b
  FFF61A79  C77928            mov.b   r9, 28h[r7]
  FFF61A7C  3F6904            rtsd    #10h, r6-r9
