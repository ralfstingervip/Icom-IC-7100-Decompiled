; ============================================================================
; Function: sub_FFF4F7BB
; Address:  0xFFF4F7BB - 0xFFF4F7D5 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68603 (sub_FFF685EB) [Code_Near_Call]
; ============================================================================

sub_FFF4F7BB:
  ; XREF IN: 0xFFF68603(Code_Near_Call)
  FFF4F7BB  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F7C1  F053              bset    #3, [r5].b
  FFF4F7C3  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F7C9  FB42503E0000      mov.l   #byte_3E50, r4  ; XREF OUT: 0x00003E50:byte_3E50
  FFF4F7CF  F053              bset    #3, [r5].b
  FFF4F7D1  F84400            mov.b   #0, [r4]
  FFF4F7D4  02                rts
