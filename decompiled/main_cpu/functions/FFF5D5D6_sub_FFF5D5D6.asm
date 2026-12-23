; ============================================================================
; Function: sub_FFF5D5D6
; Address:  0xFFF5D5D6 - 0xFFF5D613 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F74B (sub_FFF5F6C0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6149E (sub_FFF6149E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF95: 'C:\\IC-7100'
; ============================================================================

sub_FFF5D5D6:
  ; XREF IN: 0xFFF5F74B(Code_Near_Call)
  FFF5D5D6  FB32A0140000      mov.l   #byte_14A0, r3  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D5DC  EC31              mov.l   [r3], r1
  FFF5D5DE  39273E            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5D5E1  754244            mov.l   #44h, r2 ; 'D'
  FFF5D5E4  397AF9            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D5E7  6101              cmp     #0, r1
  FFF5D5E9  2120              bne.b   loc_FFF5D609  ; XREF OUT: 0xFFF5D609:loc_FFF5D609
  FFF5D5EB  FB121C150000      mov.l   #byte_151C, r1  ; XREF OUT: 0x0000151C:byte_151C
  FFF5D5F1  3909F8            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D5F4  FB221C150000      mov.l   #byte_151C, r2  ; XREF OUT: 0x0000151C:byte_151C
  FFF5D5FA  FB1295EFF9FF      mov.l   #aCIc7100_0, r1; "C:\\IC-7100"  ; XREF OUT: 0xFFF9EF95:aCIc7100_0
  FFF5D600  399E3E            bsr.w   sub_FFF6149E  ; XREF OUT: 0xFFF6149E:sub_FFF6149E
  FFF5D603  754244            mov.l   #44h, r2 ; 'D'
  FFF5D606  3958F9            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5D609:
  ; XREF IN: 0xFFF5D5E9(Code_Near_Jump)
  FFF5D609  FB32A0140000      mov.l   #byte_14A0, r3  ; XREF OUT: 0x000014A0:byte_14A0
  FFF5D60F  F836FF            mov.l   #-1, [r3]
  FFF5D612  02                rts
