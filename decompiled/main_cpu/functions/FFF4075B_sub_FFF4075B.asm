; ============================================================================
; Function: sub_FFF4075B
; Address:  0xFFF4075B - 0xFFF40769 (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF18844 (sub_FFF1876A) [Code_Near_Call]
;   <- 0xFFF1CEBA (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF29041 (sub_FFF28FBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF40A09 (sub_FFF40A09) [Code_Near_Call]
;   -> 0xFFF409FE (sub_FFF409FE) [Code_Near_Call]
;   -> 0xFFF406EF (sub_FFF406EF) [Code_Near_Jump]
; ============================================================================

sub_FFF4075B:
  ; XREF IN: 0xFFF18844(Code_Near_Call), 0xFFF1CEBA(Code_Near_Call), 0xFFF29041(Code_Near_Call)
  FFF4075B  05AE0200          bsr.a   sub_FFF40A09  ; XREF OUT: 0xFFF40A09:sub_FFF40A09
  FFF4075F  6101              cmp     #0, r1
  FFF40761  17                beq.s   loc_FFF40768  ; XREF OUT: 0xFFF40768:loc_FFF40768
  FFF40762  059C0200          bsr.a   sub_FFF409FE  ; XREF OUT: 0xFFF409FE:sub_FFF409FE
  FFF40766  2E89              bra.b   sub_FFF406EF  ; XREF OUT: 0xFFF406EF:sub_FFF406EF
loc_FFF40768:
  ; XREF IN: 0xFFF40761(Code_Near_Jump)
  FFF40768  02                rts
