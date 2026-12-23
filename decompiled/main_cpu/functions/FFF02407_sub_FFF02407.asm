; ============================================================================
; Function: sub_FFF02407
; Address:  0xFFF02407 - 0xFFF024A2 (size=155 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF175F0 (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF02407:
  ; XREF IN: 0xFFF175F0(Code_Near_Call)
  FFF02407  6E28              pushm   r2-r8
  FFF02409  FB6E50C008        mov.l   #byte_8C050, r6  ; XREF OUT: 0x0008C050:byte_8C050
  FFF0240E  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF02413  5845              movu.b  [r4], r5
  FFF02415  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF0241A  5823              movu.b  [r2], r3
  FFF0241C  6688              mov.l   #8, r8
loc_FFF0241E:
  ; XREF IN: 0xFFF0249D(Code_Near_Jump)
  FFF0241E  03                nop
  FFF0241F  03                nop
  FFF02420  03                nop
  FFF02421  03                nop
  FFF02422  03                nop
  FFF02423  03                nop
  FFF02424  03                nop
  FFF02425  03                nop
  FFF02426  03                nop
  FFF02427  03                nop
  FFF02428  03                nop
  FFF02429  03                nop
  FFF0242A  03                nop
  FFF0242B  03                nop
  FFF0242C  03                nop
  FFF0242D  03                nop
  FFF0242E  03                nop
  FFF0242F  03                nop
  FFF02430  03                nop
  FFF02431  03                nop
  FFF02432  03                nop
  FFF02433  03                nop
  FFF02434  03                nop
  FFF02435  03                nop
  FFF02436  03                nop
  FFF02437  03                nop
  FFF02438  03                nop
  FFF02439  03                nop
  FFF0243A  03                nop
  FFF0243B  03                nop
  FFF0243C  03                nop
  FFF0243D  03                nop
  FFF0243E  03                nop
  FFF0243F  03                nop
  FFF02440  03                nop
  FFF02441  03                nop
  FFF02442  03                nop
  FFF02443  03                nop
  FFF02444  03                nop
  FFF02445  03                nop
  FFF02446  03                nop
  FFF02447  03                nop
  FFF02448  03                nop
  FFF02449  03                nop
  FFF0244A  03                nop
  FFF0244B  03                nop
  FFF0244C  03                nop
  FFF0244D  03                nop
  FFF0244E  03                nop
  FFF0244F  03                nop
  FFF02450  03                nop
  FFF02451  03                nop
  FFF02452  03                nop
  FFF02453  03                nop
  FFF02454  03                nop
  FFF02455  03                nop
  FFF02456  03                nop
  FFF02457  03                nop
  FFF02458  03                nop
  FFF02459  03                nop
  FFF0245A  03                nop
  FFF0245B  7865              bset    #6, r5
  FFF0245D  C345              mov.b   r5, [r4]
  FFF0245F  5867              movu.b  [r6], r7
  FFF02461  6C11              shll    #1, r1
  FFF02463  7C77              btst    #7, r7
  FFF02465  FDE021            bmgeu   #0, r1
  FFF02468  03                nop
  FFF02469  03                nop
  FFF0246A  03                nop
  FFF0246B  03                nop
  FFF0246C  03                nop
  FFF0246D  03                nop
  FFF0246E  03                nop
  FFF0246F  03                nop
  FFF02470  03                nop
  FFF02471  03                nop
  FFF02472  03                nop
  FFF02473  03                nop
  FFF02474  03                nop
  FFF02475  03                nop
  FFF02476  03                nop
  FFF02477  03                nop
  FFF02478  03                nop
  FFF02479  03                nop
  FFF0247A  03                nop
  FFF0247B  03                nop
  FFF0247C  03                nop
  FFF0247D  03                nop
  FFF0247E  03                nop
  FFF0247F  03                nop
  FFF02480  03                nop
  FFF02481  03                nop
  FFF02482  03                nop
  FFF02483  03                nop
  FFF02484  03                nop
  FFF02485  03                nop
  FFF02486  03                nop
  FFF02487  03                nop
  FFF02488  03                nop
  FFF02489  03                nop
  FFF0248A  03                nop
  FFF0248B  03                nop
  FFF0248C  03                nop
  FFF0248D  03                nop
  FFF0248E  03                nop
  FFF0248F  03                nop
  FFF02490  03                nop
  FFF02491  03                nop
  FFF02492  03                nop
  FFF02493  03                nop
  FFF02494  7A65              bclr    #6, r5
  FFF02496  C345              mov.b   r5, [r4]
  FFF02498  03                nop
  FFF02499  03                nop
  FFF0249A  03                nop
  FFF0249B  6018              sub     #1, r8
  FFF0249D  2181              bne.b   loc_FFF0241E  ; XREF OUT: 0xFFF0241E:loc_FFF0241E
  FFF0249F  6F28              popm    r2-r8
  FFF024A1  02                rts
