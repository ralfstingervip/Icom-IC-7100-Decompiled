; ============================================================================
; Function: sub_FFF32920
; Address:  0xFFF32920 - 0xFFF32966 (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F624 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF32920:
  ; XREF IN: 0xFFF2F624(Code_Near_Call)
  FFF32920  7EA6              push.l  r6
  FFF32922  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF32928  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF3292E  5C52              movu.w  [r5], r2
  FFF32930  EF61              mov.l   r6, r1
  FFF32932  3985BD            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF32935  FB5254B10000      mov.l   #byte_B154, r5  ; XREF OUT: 0x0000B154:byte_B154
  FFF3293B  C5560202          mov.b   2[r5], 2[r6]
  FFF3293F  C5560303          mov.b   3[r5], 3[r6]
  FFF32943  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF32949  5C54              movu.w  [r5], r4
  FFF3294B  716205            add     #5, r6, r2
  FFF3294E  6214              add     #1, r4
  FFF32950  8164              mov.b   r4, 4[r6]
  FFF32952  6601              mov.l   #0, r1
  FFF32954  05CB26FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF32958  B16D              movu.b  5[r6], r5
  FFF3295A  6155              cmp     #5, r5
  FFF3295C  14                beq.s   loc_FFF32960  ; XREF OUT: 0xFFF32960:loc_FFF32960
  FFF3295D  6165              cmp     #6, r5
  FFF3295F  1C                bne.s   loc_FFF32963  ; XREF OUT: 0xFFF32963:loc_FFF32963
loc_FFF32960:
  ; XREF IN: 0xFFF3295C(Code_Near_Jump)
  FFF32960  3C6400            mov.b   #0, 4[r6]
loc_FFF32963:
  ; XREF IN: 0xFFF3295F(Code_Near_Jump)
  FFF32963  3F6601            rtsd    #4, r6-r6
