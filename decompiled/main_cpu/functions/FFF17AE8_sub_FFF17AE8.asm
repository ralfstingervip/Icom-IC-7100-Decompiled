; ============================================================================
; Function: sub_FFF17AE8
; Address:  0xFFF17AE8 - 0xFFF17B1A (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08B8D (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF2D26B (sub_FFF2D263) [Code_Near_Jump]
;   <- 0xFFF2D28B (sub_FFF2D26F) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF17B1A (sub_FFF17B1A) [Code_Near_Call]
; ============================================================================

sub_FFF17AE8:
  ; XREF IN: 0xFFF08B8D(Code_Near_Call), 0xFFF2D26B(Code_Near_Jump), 0xFFF2D28B(Code_Near_Jump)
  FFF17AE8  7EA6              push.l  r6
  FFF17AEA  FB3259A80000      mov.l   #byte_A859, r3  ; XREF OUT: 0x0000A859:byte_A859
  FFF17AF0  5834              movu.b  [r3], r4
  FFF17AF2  5B16              movu.b  r1, r6
  FFF17AF4  6104              cmp     #0, r4
  FFF17AF6  15                beq.s   loc_FFF17AFB  ; XREF OUT: 0xFFF17AFB:loc_FFF17AFB
  FFF17AF7  4764              cmp     r6, r4
  FFF17AF9  211E              bne.b   loc_FFF17B17  ; XREF OUT: 0xFFF17B17:loc_FFF17B17
loc_FFF17AFB:
  ; XREF IN: 0xFFF17AF6(Code_Near_Jump)
  FFF17AFB  EF61              mov.l   r6, r1
  FFF17AFD  391D00            bsr.w   sub_FFF17B1A  ; XREF OUT: 0xFFF17B1A:sub_FFF17B1A
  FFF17B00  6101              cmp     #0, r1
  FFF17B02  1B                bne.s   loc_FFF17B05  ; XREF OUT: 0xFFF17B05:loc_FFF17B05
  FFF17B03  6606              mov.l   #0, r6
loc_FFF17B05:
  ; XREF IN: 0xFFF17B02(Code_Near_Jump)
  FFF17B05  6011              sub     #1, r1
  FFF17B07  FB425AA80000      mov.l   #byte_A85A, r4  ; XREF OUT: 0x0000A85A:byte_A85A
  FFF17B0D  FB3259A80000      mov.l   #byte_A859, r3  ; XREF OUT: 0x0000A859:byte_A859
  FFF17B13  C341              mov.b   r1, [r4]
  FFF17B15  C336              mov.b   r6, [r3]
loc_FFF17B17:
  ; XREF IN: 0xFFF17AF9(Code_Near_Jump)
  FFF17B17  3F6601            rtsd    #4, r6-r6
