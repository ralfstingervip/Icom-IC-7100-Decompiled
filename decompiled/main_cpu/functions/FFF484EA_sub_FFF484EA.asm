; ============================================================================
; Function: sub_FFF484EA
; Address:  0xFFF484EA - 0xFFF48551 (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF48F82 (sub_FFF48F53) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF484EA:
  ; XREF IN: 0xFFF48F82(Code_Near_Call)
  FFF484EA  7EA6              push.l  r6
  FFF484EC  60C0              sub     #0Ch, sp
  FFF484EE  EF16              mov.l   r1, r6
  FFF484F0  FB2286EEF9FF      mov.l   #unk_FFF9EE86, r2  ; XREF OUT: 0xFFF9EE86:unk_FFF9EE86
  FFF484F6  EF01              mov.l   sp, r1
  FFF484F8  66C3              mov.l   #0Ch, r3
  FFF484FA  7F8F              smovf
  FFF484FC  6603              mov.l   #0, r3
  FFF484FE  6662              mov.l   #6, r2
  FFF48500  EF61              mov.l   r6, r1
  FFF48502  39D7FE            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF48505  711F00            add     #0, r1, r15
  FFF48508  2144              bne.b   loc_FFF4854C  ; XREF OUT: 0xFFF4854C:loc_FFF4854C
  FFF4850A  716203            add     #3, r6, r2
  FFF4850D  5824              movu.b  [r2], r4
  FFF4850F  FD3C23            movu.b  [-r2], r3
  FFF48512  7144D0            add     #-30h, r4, r4
  FFF48515  7135D0            add     #-30h, r3, r5
  FFF48518  63A5              mul     #0Ah, r5
  FFF4851A  4B54              add     r5, r4
  FFF4851C  5B44              movu.b  r4, r4
  FFF4851E  6012              sub     #1, r2
  FFF48520  6114              cmp     #1, r4
  FFF48522  2928              blt.b   loc_FFF4854A  ; XREF OUT: 0xFFF4854A:loc_FFF4854A
  FFF48524  61C4              cmp     #0Ch, r4
  FFF48526  2A24              bgt.b   loc_FFF4854A  ; XREF OUT: 0xFFF4854A:loc_FFF4854A
  FFF48528  7141FF            add     #-1, r4, r1
  FFF4852B  660F              mov.l   #0, r15
  FFF4852D  5825              movu.b  [r2], r5
  FFF4852F  FD3C23            movu.b  [-r2], r3
  FFF48532  7155D0            add     #-30h, r5, r5
  FFF48535  7134D0            add     #-30h, r3, r4
  FFF48538  63A4              mul     #0Ah, r4
  FFF4853A  4B45              add     r4, r5
  FFF4853C  5B54              movu.b  r5, r4
  FFF4853E  6104              cmp     #0, r4
  FFF48540  12                beq.s   loc_FFF4854A  ; XREF OUT: 0xFFF4854A:loc_FFF4854A
  FFF48541  5B11              movu.b  r1, r1
  FFF48543  FEC105            movu.b  [r1, sp], r5
  FFF48546  4754              cmp     r5, r4
  FFF48548  2B04              ble.b   loc_FFF4854C  ; XREF OUT: 0xFFF4854C:loc_FFF4854C
loc_FFF4854A:
  ; XREF IN: 0xFFF48522(Code_Near_Jump), 0xFFF48526(Code_Near_Jump), 0xFFF48540(Code_Near_Jump)
  FFF4854A  661F              mov.l   #1, r15
loc_FFF4854C:
  ; XREF IN: 0xFFF48508(Code_Near_Jump), 0xFFF48548(Code_Near_Jump)
  FFF4854C  EFF1              mov.l   r15, r1
  FFF4854E  3F6604            rtsd    #10h, r6-r6
