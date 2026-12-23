; ============================================================================
; Function: sub_FFF53526
; Address:  0xFFF53526 - 0xFFF53545 (size=31 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF53496 (sub_FFF53473) [Code_Near_Call]
;   <- 0xFFF534BC (sub_FFF534B4) [Code_Near_Call]
;   <- 0xFFF534E1 (sub_FFF534D8) [Code_Near_Call]
;   <- 0xFFF5350C (sub_FFF53500) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4D399 (sub_FFF4D399) [Code_Near_Call]
; ============================================================================

sub_FFF53526:
  ; XREF IN: 0xFFF53496(Code_Near_Call), 0xFFF534BC(Code_Near_Call), 0xFFF534E1(Code_Near_Call), 0xFFF5350C(Code_Near_Call)
  FFF53526  FB3262EB0000      mov.l   #byte_EB62, r3  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5352C  5835              movu.b  [r3], r5
  FFF5352E  5B14              movu.b  r1, r4
  FFF53530  6105              cmp     #0, r5
  FFF53532  1A                bne.s   loc_FFF5353C  ; XREF OUT: 0xFFF5353C:loc_FFF5353C
  FFF53533  EF41              mov.l   r4, r1
  FFF53535  05649EFF          bsr.a   sub_FFF4D399  ; XREF OUT: 0xFFF4D399:sub_FFF4D399
  FFF53539  EF15              mov.l   r1, r5
  FFF5353B  0F                bra.s   loc_FFF53542  ; XREF OUT: 0xFFF53542:loc_FFF53542
loc_FFF5353C:
  ; XREF IN: 0xFFF53532(Code_Near_Jump)
  FFF5353C  453486            cmp     86h[r3], r4
  FFF5353F  FCDB59            sclt.l  r5
loc_FFF53542:
  ; XREF IN: 0xFFF5353B(Code_Near_Jump)
  FFF53542  EF51              mov.l   r5, r1
  FFF53544  02                rts
