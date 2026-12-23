; ============================================================================
; Function: sub_FFF3F6F6
; Address:  0xFFF3F6F6 - 0xFFF3F726 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F3A8 (sub_FFF3F28A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3E4D4 (sub_FFF3E4D4) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
; ============================================================================

sub_FFF3F6F6:
  ; XREF IN: 0xFFF3F3A8(Code_Near_Call)
  FFF3F6F6  05CFEDFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3F6FA  6101              cmp     #0, r1
  FFF3F6FC  17                beq.s   loc_FFF3F703  ; XREF OUT: 0xFFF3F703:loc_FFF3F703
  FFF3F6FD  05D7EDFF          bsr.a   sub_FFF3E4D4  ; XREF OUT: 0xFFF3E4D4:sub_FFF3E4D4
  FFF3F701  2E20              bra.b   loc_FFF3F721  ; XREF OUT: 0xFFF3F721:loc_FFF3F721
loc_FFF3F703:
  ; XREF IN: 0xFFF3F6FC(Code_Near_Jump)
  FFF3F703  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F709  EC45              mov.l   [r4], r5
  FFF3F70B  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F711  F447              btst    #7, [r4].b
  FFF3F713  FCDB32            scgeu.l r3
  FFF3F716  F446              btst    #6, [r4].b
  FFF3F718  FCDB42            scgeu.l r4
  FFF3F71B  5743              or      r4, r3
  FFF3F71D  16                beq.s   loc_FFF3F723  ; XREF OUT: 0xFFF3F723:loc_FFF3F723
  FFF3F71E  3992FF            bsr.w   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
loc_FFF3F721:
  ; XREF IN: 0xFFF3F701(Code_Near_Jump)
  FFF3F721  EF15              mov.l   r1, r5
loc_FFF3F723:
  ; XREF IN: 0xFFF3F71D(Code_Near_Jump)
  FFF3F723  EF51              mov.l   r5, r1
  FFF3F725  02                rts
