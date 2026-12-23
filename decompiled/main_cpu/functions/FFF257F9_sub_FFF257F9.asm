; ============================================================================
; Function: sub_FFF257F9
; Address:  0xFFF257F9 - 0xFFF25884 (size=139 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF258D1 (sub_FFF258BD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF257C0 (sub_FFF257C0) [Code_Near_Call]
;   -> 0xFFF257D5 (sub_FFF257D5) [Code_Near_Call]
; ============================================================================

sub_FFF257F9:
  ; XREF IN: 0xFFF258D1(Code_Near_Call)
  FFF257F9  6E6B              pushm   r6-r11
  FFF257FB  FBB262340000      mov.l   #byte_3462, r11  ; XREF OUT: 0x00003462:byte_3462
  FFF25801  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF25807  CDB70A            mov.b   0Ah[r11], r7
  FFF2580A  CDB90B            mov.b   0Bh[r11], r9
  FFF2580D  59BA05            movu.b  5[r11], r10
  FFF25810  F55707            btst    #7, 7[r5].b
  FFF25813  2118              bne.b   loc_FFF2582B  ; XREF OUT: 0xFFF2582B:loc_FFF2582B
  FFF25815  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2581B  F457              btst    #7, [r5].b
  FFF2581D  FCDB42            scgeu.l r4
  FFF25820  7E04              not     r4
  FFF25822  F456              btst    #6, [r5].b
  FFF25824  FCDB52            scgeu.l r5
  FFF25827  FC3354            tst     r5, r4
  FFF2582A  15                beq.s   loc_FFF2582F  ; XREF OUT: 0xFFF2582F:loc_FFF2582F
loc_FFF2582B:
  ; XREF IN: 0xFFF25813(Code_Near_Jump)
  FFF2582B  6609              mov.l   #0, r9
  FFF2582D  EF97              mov.l   r9, r7
loc_FFF2582F:
  ; XREF IN: 0xFFF2582A(Code_Near_Jump)
  FFF2582F  3991FF            bsr.w   sub_FFF257C0  ; XREF OUT: 0xFFF257C0:sub_FFF257C0
  FFF25832  6666              mov.l   #6, r6
  FFF25834  6608              mov.l   #0, r8
  FFF25836  6101              cmp     #0, r1
  FFF25838  15                beq.s   loc_FFF2583D  ; XREF OUT: 0xFFF2583D:loc_FFF2583D
  FFF25839  6646              mov.l   #4, r6
  FFF2583B  6618              mov.l   #1, r8
loc_FFF2583D:
  ; XREF IN: 0xFFF25838(Code_Near_Jump)
  FFF2583D  0609B706          add     6[r11].b, r7
  FFF25841  EFA2              mov.l   r10, r2
  FFF25843  EF63              mov.l   r6, r3
  FFF25845  CF71              mov.b   r7, r1
  FFF25847  398EFF            bsr.w   sub_FFF257D5  ; XREF OUT: 0xFFF257D5:sub_FFF257D5
  FFF2584A  0609B906          add     6[r11].b, r9
  FFF2584E  EF17              mov.l   r1, r7
  FFF25850  EFA2              mov.l   r10, r2
  FFF25852  EF63              mov.l   r6, r3
  FFF25854  CF91              mov.b   r9, r1
  FFF25856  397FFF            bsr.w   sub_FFF257D5  ; XREF OUT: 0xFFF257D5:sub_FFF257D5
  FFF25859  4717              cmp     r1, r7
  FFF2585B  2808              bge.b   loc_FFF25863  ; XREF OUT: 0xFFF25863:loc_FFF25863
  FFF2585D  EF75              mov.l   r7, r5
  FFF2585F  EF17              mov.l   r1, r7
  FFF25861  EF51              mov.l   r5, r1
loc_FFF25863:
  ; XREF IN: 0xFFF2585B(Code_Near_Jump)
  FFF25863  4367              sub     r6, r7
  FFF25865  4B16              add     r1, r6
  FFF25867  FB4242B20000      mov.l   #byte_B242, r4  ; XREF OUT: 0x0000B242:byte_B242
  FFF2586D  6217              add     #1, r7
  FFF2586F  6016              sub     #1, r6
  FFF25871  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25877  C347              mov.b   r7, [r4]
  FFF25879  804E              mov.b   r6, 1[r4]
  FFF2587B  7C08              btst    #0, r8
  FFF2587D  FCE55251          bmgeu   #1, 51h[r5].b
  FFF25881  3F6B06            rtsd    #18h, r6-r11
