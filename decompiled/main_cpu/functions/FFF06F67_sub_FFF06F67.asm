; ============================================================================
; Function: sub_FFF06F67
; Address:  0xFFF06F67 - 0xFFF06F87 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28CF7 (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4E3C5 (sub_FFF4E3C5) [Code_Near_Call]
; ============================================================================

sub_FFF06F67:
  ; XREF IN: 0xFFF28CF7(Code_Near_Call)
  FFF06F67  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF06F6D  F455              btst    #5, [r5].b
  FFF06F6F  2017              beq.b   loc_FFF06F86  ; XREF OUT: 0xFFF06F86:loc_FFF06F86
  FFF06F71  05547404          bsr.a   sub_FFF4E3C5  ; XREF OUT: 0xFFF4E3C5:sub_FFF4E3C5
  FFF06F75  FB4217D60000      mov.l   #byte_D617, r4  ; XREF OUT: 0x0000D617:byte_D617
  FFF06F7B  4441              cmp     [r4], r1
  FFF06F7D  11                beq.s   loc_FFF06F86  ; XREF OUT: 0xFFF06F86:loc_FFF06F86
  FFF06F7E  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06F84  F055              bset    #5, [r5].b
loc_FFF06F86:
  ; XREF IN: 0xFFF06F6F(Code_Near_Jump), 0xFFF06F7D(Code_Near_Jump)
  FFF06F86  02                rts
