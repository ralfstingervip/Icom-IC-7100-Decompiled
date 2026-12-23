; ============================================================================
; Function: sub_FFF55F6A
; Address:  0xFFF55F6A - 0xFFF55FD4 (size=106 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF486B0 (sub_FFF486B0) [Code_Near_Call]
;   -> 0xFFF55F00 (sub_FFF55F00) [Code_Near_Call]
; ============================================================================

sub_FFF55F6A:
  FFF55F6A  7EA6              push.l  r6
  FFF55F6C  6080              sub     #8, sp
  FFF55F6E  FB4238C30000      mov.l   #byte_C338, r4  ; XREF OUT: 0x0000C338:byte_C338
  FFF55F74  DC45              mov.w   [r4], r5
  FFF55F76  EF16              mov.l   r1, r6
  FFF55F78  6105              cmp     #0, r5
  FFF55F7A  2049              beq.b   loc_FFF55FC3  ; XREF OUT: 0xFFF55FC3:loc_FFF55FC3
  FFF55F7C  EF01              mov.l   sp, r1
  FFF55F7E  053227FF          bsr.a   sub_FFF486B0  ; XREF OUT: 0xFFF486B0:sub_FFF486B0
  FFF55F82  5804              movu.b  8+var_8[sp], r4
  FFF55F84  6104              cmp     #0, r4
  FFF55F86  202B              beq.b   loc_FFF55FB1  ; XREF OUT: 0xFFF55FB1:loc_FFF55FB1
  FFF55F88  B083              movu.b  8+var_6[sp], r3
  FFF55F8A  7145D0            add     #-30h, r4, r5
  FFF55F8D  B00C              movu.b  8+var_7[sp], r4
  FFF55F8F  63A3              mul     #0Ah, r3
  FFF55F91  63A5              mul     #0Ah, r5
  FFF55F93  7144D0            add     #-30h, r4, r4
  FFF55F96  4B45              add     r4, r5
  FFF55F98  5B54              movu.b  r5, r4
  FFF55F9A  75143C            mul     #3Ch, r4 ; '<'
  FFF55F9D  4B43              add     r4, r3
  FFF55F9F  723220FE          add     #-1E0h, r3, r2
  FFF55FA3  490203            add     8+var_5[sp], r2
  FFF55FA6  7122D0            add     #-30h, r2, r2
  FFF55FA9  716103            add     #3, r6, r1
  FFF55FAC  DF22              mov.w   r2, r2
  FFF55FAE  3952FF            bsr.w   sub_FFF55F00  ; XREF OUT: 0xFFF55F00:sub_FFF55F00
loc_FFF55FB1:
  ; XREF IN: 0xFFF55F86(Code_Near_Jump)
  FFF55FB1  F8692020          mov.w   #2020h, [r6]
  FFF55FB5  3C6220            mov.b   #20h, 2[r6] ; ' '
  FFF55FB8  C5060407          mov.b   8+var_4[sp], 7[r6]
  FFF55FBC  C5060508          mov.b   8+var_3[sp], 8[r6]
  FFF55FC0  3F6603            rtsd    #0Ch, r6-r6
loc_FFF55FC3:
  ; XREF IN: 0xFFF55F7A(Code_Near_Jump)
  FFF55FC3  F8695455          mov.w   #5554h, [r6]
  FFF55FC7  3C6243            mov.b   #43h, 2[r6] ; 'C'
  FFF55FCA  716103            add     #3, r6, r1
  FFF55FCD  05E326FF          bsr.a   sub_FFF486B0  ; XREF OUT: 0xFFF486B0:sub_FFF486B0
  FFF55FD1  3F6603            rtsd    #0Ch, r6-r6
