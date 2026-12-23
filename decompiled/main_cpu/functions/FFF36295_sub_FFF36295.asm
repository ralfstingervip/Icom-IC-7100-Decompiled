; ============================================================================
; Function: sub_FFF36295
; Address:  0xFFF36295 - 0xFFF362DD (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D94 (sub_FFF35D6D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A6F (sub_FFF43A6F) [Code_Near_Call]
; ============================================================================

sub_FFF36295:
  ; XREF IN: 0xFFF35D94(Code_Near_Call)
  FFF36295  7EA6              push.l  r6
  FFF36297  05D8D700          bsr.a   sub_FFF43A6F  ; XREF OUT: 0xFFF43A6F:sub_FFF43A6F
  FFF3629B  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF362A1  5835              movu.b  [r3], r5
  FFF362A3  FB62A5C9F9FF      mov.l   #unk_FFF9C9A5, r6  ; XREF OUT: 0xFFF9C9A5:unk_FFF9C9A5
  FFF362A9  4B16              add     r1, r6
  FFF362AB  FB4288070000      mov.l   #byte_788, r4  ; XREF OUT: 0x00000788:byte_788
  FFF362B1  6115              cmp     #1, r5
  FFF362B3  2012              beq.b   loc_FFF362C5  ; XREF OUT: 0xFFF362C5:loc_FFF362C5
  FFF362B5  FB52CBB10000      mov.l   #byte_B1CB, r5  ; XREF OUT: 0x0000B1CB:byte_B1CB
  FFF362BB  F457              btst    #7, [r5].b
  FFF362BD  18                bne.s   loc_FFF362C5  ; XREF OUT: 0xFFF362C5:loc_FFF362C5
  FFF362BE  F467              btst    #7, [r6].b
  FFF362C0  FCF54201          bmgeu   #5, 1[r4].b
  FFF362C4  0C                bra.s   loc_FFF362C8  ; XREF OUT: 0xFFF362C8:loc_FFF362C8
loc_FFF362C5:
  ; XREF IN: 0xFFF362B3(Code_Near_Jump), 0xFFF362BD(Code_Near_Jump)
  FFF362C5  F14501            bset    #5, 1[r4].b
loc_FFF362C8:
  ; XREF IN: 0xFFF362C4(Code_Near_Jump)
  FFF362C8  F466              btst    #6, [r6].b
  FFF362CA  FCF14201          bmgeu   #4, 1[r4].b
  FFF362CE  F465              btst    #5, [r6].b
  FFF362D0  FCF94201          bmgeu   #6, 1[r4].b
  FFF362D4  F464              btst    #4, [r6].b
  FFF362D6  FCFD4201          bmgeu   #7, 1[r4].b
  FFF362DA  3F6601            rtsd    #4, r6-r6
