; ============================================================================
; Function: sub_FFF6F367
; Address:  0xFFF6F367 - 0xFFF6F374 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F470 (sub_FFF6F470) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3511B (sub_FFF3511B) [Code_Near_Call]
; ============================================================================

sub_FFF6F367:
  ; XREF IN: 0xFFF6F470(Code_Near_Call)
  FFF6F367  05B45DFC          bsr.a   sub_FFF3511B  ; XREF OUT: 0xFFF3511B:sub_FFF3511B
  FFF6F36B  FB52A0270000      mov.l   #byte_27A0, r5  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F371  8359              mov.b   r1, 0Dh[r5]
  FFF6F373  02                rts
