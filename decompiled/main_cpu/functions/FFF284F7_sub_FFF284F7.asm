; ============================================================================
; Function: sub_FFF284F7
; Address:  0xFFF284F7 - 0xFFF28586 (size=143 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF289C3 (sub_FFF288CC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF283E5 (sub_FFF283E5) [Code_Near_Call]
;   -> 0xFFF282F3 (sub_FFF282F3) [Code_Near_Call]
;   -> 0xFFF282D5 (sub_FFF282D5) [Code_Near_Call]
;   -> 0xFFF283AD (sub_FFF283AD) [Code_Near_Call]
;   -> 0xFFF283D4 (sub_FFF283D4) [Code_Near_Call]
;   -> 0xFFF031E8 (sub_FFF031E8) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF2842B (sub_FFF2842B) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF284F7:
  ; XREF IN: 0xFFF289C3(Code_Near_Call)
  FFF284F7  7EA6              push.l  r6
  FFF284F9  39ECFE            bsr.w   sub_FFF283E5  ; XREF OUT: 0xFFF283E5:sub_FFF283E5
  FFF284FC  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF28502  FB62A2B20000      mov.l   #byte_B2A2, r6  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF28508  F9449804          mov.b   #4, 98h[r4]
  FFF2850C  EF61              mov.l   r6, r1
  FFF2850E  754342            mov.l   #42h, r3 ; 'B'
  FFF28511  754220            mov.l   #20h, r2 ; ' '
  FFF28514  7F88              sstr.b
  FFF28516  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF2851C  5845              movu.b  [r4], r5
  FFF2851E  6105              cmp     #0, r5
  FFF28520  2139              bne.b   loc_FFF28559  ; XREF OUT: 0xFFF28559:loc_FFF28559
  FFF28522  FB42F3880000      mov.l   #byte_88F3, r4  ; XREF OUT: 0x000088F3:byte_88F3
  FFF28528  5845              movu.b  [r4], r5
  FFF2852A  6115              cmp     #1, r5
  FFF2852C  200C              beq.b   loc_FFF28538  ; XREF OUT: 0xFFF28538:loc_FFF28538
  FFF2852E  6125              cmp     #2, r5
  FFF28530  2017              beq.b   loc_FFF28547  ; XREF OUT: 0xFFF28547:loc_FFF28547
  FFF28532  6135              cmp     #3, r5
  FFF28534  201D              beq.b   loc_FFF28551  ; XREF OUT: 0xFFF28551:loc_FFF28551
  FFF28536  2E36              bra.b   loc_FFF2856C  ; XREF OUT: 0xFFF2856C:loc_FFF2856C
loc_FFF28538:
  ; XREF IN: 0xFFF2852C(Code_Near_Jump)
  FFF28538  716104            add     #4, r6, r1
  FFF2853B  39B8FD            bsr.w   sub_FFF282F3  ; XREF OUT: 0xFFF282F3:sub_FFF282F3
  FFF2853E  716125            add     #25h, r6, r1 ; '%'
  FFF28541  3994FD            bsr.w   sub_FFF282D5  ; XREF OUT: 0xFFF282D5:sub_FFF282D5
  FFF28544  3F6601            rtsd    #4, r6-r6
loc_FFF28547:
  ; XREF IN: 0xFFF28530(Code_Near_Jump)
  FFF28547  EF61              mov.l   r6, r1
  FFF28549  6612              mov.l   #1, r2
  FFF2854B  3962FE            bsr.w   sub_FFF283AD  ; XREF OUT: 0xFFF283AD:sub_FFF283AD
  FFF2854E  3F6601            rtsd    #4, r6-r6
loc_FFF28551:
  ; XREF IN: 0xFFF28534(Code_Near_Jump)
  FFF28551  EF61              mov.l   r6, r1
  FFF28553  3981FE            bsr.w   sub_FFF283D4  ; XREF OUT: 0xFFF283D4:sub_FFF283D4
  FFF28556  3F6601            rtsd    #4, r6-r6
loc_FFF28559:
  ; XREF IN: 0xFFF28520(Code_Near_Jump)
  FFF28559  058FACFD          bsr.a   sub_FFF031E8  ; XREF OUT: 0xFFF031E8:sub_FFF031E8
  FFF2855D  EF12              mov.l   r1, r2
  FFF2855F  716104            add     #4, r6, r1
  FFF28562  05A525FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF28566  39C5FE            bsr.w   sub_FFF2842B  ; XREF OUT: 0xFFF2842B:sub_FFF2842B
  FFF28569  3F6601            rtsd    #4, r6-r6
loc_FFF2856C:
  ; XREF IN: 0xFFF28536(Code_Near_Jump)
  FFF2856C  6040              sub     #4, sp
  FFF2856E  F80501            mov.w   #1, 4+var_4[sp]
  FFF28571  716219            add     #19h, r6, r2
  FFF28574  FB121AAF0000      mov.l   #byte_AF1A, r1  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2857A  6684              mov.l   #8, r4
  FFF2857C  6613              mov.l   #1, r3
  FFF2857E  3900CB            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF28581  6240              add     #4, sp
  FFF28583  3F6601            rtsd    #4, r6-r6
