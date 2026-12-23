; ============================================================================
; Function: sub_FFF63047
; Address:  0xFFF63047 - 0xFFF6306C (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6736D (sub_FFF67337) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF63047:
  ; XREF IN: 0xFFF6736D(Code_Near_Call)
  FFF63047  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF6304D  EC45              mov.l   [r4], r5
  FFF6304F  FB12DD160100      mov.l   #byte_116DD, r1  ; XREF OUT: 0x000116DD:byte_116DD
  FFF63055  715232            add     #32h, r5, r2 ; '2'
  FFF63058  754387            mov.l   #-79h, r3
  FFF6305B  7F8F              smovf
  FFF6305D  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF63063  F84402            mov.b   #2, [r4]
  FFF63066  6681              mov.l   #8, r1
  FFF63068  04E8D5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
