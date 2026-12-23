; ============================================================================
; Function: flash_program_and_verify
; Address:  0x00000597 - 0x000005EC (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0x00000369 (cmd_dispatch) [Code_Near_Call]
; Callees (1):
;   -> 0x0000053D (fcu_program_256b) [Code_Near_Call]
; ============================================================================

flash_program_and_verify:
  ; XREF IN: 0x00000369(Code_Near_Call)
  00000597  6E6A              pushm   r6-r10
  00000599  B01D              movu.b  1[r1], r5
  0000059B  B094              movu.b  2[r1], r4
  0000059D  FDD058            shll    #10h, r5, r8
  000005A0  6C84              shll    #8, r4
  000005A2  4B48              add     r4, r8
  000005A4  491803            add     3[r1], r8
  000005A7  708A000000FF      add     #-1000000h, r8, r10
  000005AD  6617              mov.l   #1, r7
  000005AF  711904            add     #4, r1, r9
  000005B2  FB6AE703          mov.l   #3E7h, r6
loc_5B6:
  ; XREF IN: 0x000005E5(Code_Near_Jump)
  000005B6  EF82              mov.l   r8, r2
  000005B8  EF91              mov.l   r9, r1
  000005BA  3983FF            bsr.w   fcu_program_256b  ; XREF OUT: 0x0000053D:fcu_program_256b
  000005BD  6101              cmp     #0, r1
  000005BF  2121              bne.b   loc_5E0  ; XREF OUT: 0x000005E0:loc_5E0
  000005C1  EFA2              mov.l   r10, r2
  000005C3  6603              mov.l   #0, r3
loc_5C5:
  ; XREF IN: 0x000005D6(Code_Near_Jump)
  000005C5  FEC395            movu.b  [r3, r9], r5
  000005C8  4425              cmp     [r2], r5
  000005CA  210E              bne.b   loc_5D8  ; XREF OUT: 0x000005D8:loc_5D8
  000005CC  6213              add     #1, r3
  000005CE  5F33              movu.w  r3, r3
  000005D0  6212              add     #1, r2
  000005D2  76030001          cmp     #100h, r3
  000005D6  29EF              blt.b   loc_5C5  ; XREF OUT: 0x000005C5:loc_5C5
loc_5D8:
  ; XREF IN: 0x000005CA(Code_Near_Jump)
  000005D8  76030001          cmp     #100h, r3
  000005DC  1F                bne.s   loc_5E3  ; XREF OUT: 0x000005E3:loc_5E3
  000005DD  6607              mov.l   #0, r7
  000005DF  08                bra.s   loc_5E7  ; XREF OUT: 0x000005E7:loc_5E7
loc_5E0:
  ; XREF IN: 0x000005BF(Code_Near_Jump)
  000005E0  6121              cmp     #2, r1
  000005E2  15                beq.s   loc_5E7  ; XREF OUT: 0x000005E7:loc_5E7
loc_5E3:
  ; XREF IN: 0x000005DC(Code_Near_Jump)
  000005E3  6016              sub     #1, r6
  000005E5  21D1              bne.b   loc_5B6  ; XREF OUT: 0x000005B6:loc_5B6
loc_5E7:
  ; XREF IN: 0x000005DF(Code_Near_Jump), 0x000005E2(Code_Near_Jump)
  000005E7  EF71              mov.l   r7, r1
  000005E9  3F6A05            rtsd    #14h, r6-r10
