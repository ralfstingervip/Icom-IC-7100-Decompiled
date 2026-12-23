; ============================================================================
; Function: sub_FFF295C1
; Address:  0xFFF295C1 - 0xFFF295CD (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB8E (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29570 (sub_FFF29570) [Code_Near_Call]
;   -> 0xFFF29536 (sub_FFF29536) [Code_Near_Jump]
; ============================================================================

sub_FFF295C1:
  ; XREF IN: 0xFFF1BB8E(Code_Near_Call)
  FFF295C1  39AFFF            bsr.w   sub_FFF29570  ; XREF OUT: 0xFFF29570:sub_FFF29570
  FFF295C4  6101              cmp     #0, r1
  FFF295C6  16                beq.s   loc_FFF295CC  ; XREF OUT: 0xFFF295CC:loc_FFF295CC
  FFF295C7  6601              mov.l   #0, r1
  FFF295C9  386DFF            bra.w   sub_FFF29536  ; XREF OUT: 0xFFF29536:sub_FFF29536
loc_FFF295CC:
  ; XREF IN: 0xFFF295C6(Code_Near_Jump)
  FFF295CC  02                rts
