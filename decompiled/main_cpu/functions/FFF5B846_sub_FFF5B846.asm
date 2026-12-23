; ============================================================================
; Function: sub_FFF5B846
; Address:  0xFFF5B846 - 0xFFF5B899 (size=83 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF334CB (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF5BF09 (sub_FFF5BE97) [Code_Near_Call]
; ============================================================================

sub_FFF5B846:
  ; XREF IN: 0xFFF334CB(Code_Near_Call), 0xFFF5BF09(Code_Near_Call)
  FFF5B846  5823              movu.b  [r2], r3
  FFF5B848  FBF6D0            mov.l   #-30h, r15
  FFF5B84B  4BF3              add     r15, r3
  FFF5B84D  751364            mul     #64h, r3 ; 'd'
  FFF5B850  C313              mov.b   r3, [r1]
  FFF5B852  B02D              movu.b  1[r2], r5
  FFF5B854  4BF5              add     r15, r5
  FFF5B856  63A5              mul     #0Ah, r5
  FFF5B858  4B53              add     r5, r3
  FFF5B85A  C313              mov.b   r3, [r1]
  FFF5B85C  B0A5              movu.b  2[r2], r5
  FFF5B85E  4BF5              add     r15, r5
  FFF5B860  4B53              add     r5, r3
  FFF5B862  C313              mov.b   r3, [r1]
  FFF5B864  B0AB              movu.b  3[r2], r3
  FFF5B866  B124              movu.b  4[r2], r4
  FFF5B868  4BF3              add     r15, r3
  FFF5B86A  4BF4              add     r15, r4
  FFF5B86C  B12D              movu.b  5[r2], r5
  FFF5B86E  76131027          mul     #2710h, r3
  FFF5B872  7614E803          mul     #3E8h, r4
  FFF5B876  4B43              add     r4, r3
  FFF5B878  4BF5              add     r15, r5
  FFF5B87A  B1A4              movu.b  6[r2], r4
  FFF5B87C  751564            mul     #64h, r5 ; 'd'
  FFF5B87F  4B53              add     r5, r3
  FFF5B881  4BF4              add     r15, r4
  FFF5B883  B1AD              movu.b  7[r2], r5
  FFF5B885  63A4              mul     #0Ah, r4
  FFF5B887  4B43              add     r4, r3
  FFF5B889  4BF5              add     r15, r5
  FFF5B88B  4B53              add     r5, r3
  FFF5B88D  FDA834            shar    #8, r3, r4
  FFF5B890  801C              mov.b   r4, 1[r1]
  FFF5B892  8093              mov.b   r3, 2[r1]
  FFF5B894  C5210903          mov.b   9[r2], 3[r1]
  FFF5B898  02                rts
