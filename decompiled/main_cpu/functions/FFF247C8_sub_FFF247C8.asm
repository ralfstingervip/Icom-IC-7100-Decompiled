; ============================================================================
; Function: sub_FFF247C8
; Address:  0xFFF247C8 - 0xFFF24804 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2471F (sub_FFF246FB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24968 (sub_FFF24968) [Code_Near_Jump]
; ============================================================================

sub_FFF247C8:
  ; XREF IN: 0xFFF2471F(Code_Near_Call)
  FFF247C8  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF247CE  F05D              bclr    #5, [r5].b
  FFF247D0  F05C              bclr    #4, [r5].b
  FFF247D2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF247D8  F058              bclr    #0, [r5].b
  FFF247DA  FB42F7AE0000      mov.l   #byte_AEF7, r4  ; XREF OUT: 0x0000AEF7:byte_AEF7
  FFF247E0  F84400            mov.b   #0, [r4]
  FFF247E3  FB12C8B50000      mov.l   #byte_B5C8, r1  ; XREF OUT: 0x0000B5C8:byte_B5C8
  FFF247E9  FB22F0B10000      mov.l   #byte_B1F0, r2  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF247EF  FB3AB803          mov.l   #3B8h, r3
  FFF247F3  7F8F              smovf
  FFF247F5  FB22C8B50000      mov.l   #byte_B5C8, r2  ; XREF OUT: 0x0000B5C8:byte_B5C8
  FFF247FB  FB3AB803          mov.l   #3B8h, r3
  FFF247FF  6601              mov.l   #0, r1
  FFF24801  386701            bra.w   sub_FFF24968  ; XREF OUT: 0xFFF24968:sub_FFF24968
