; ============================================================================
; Function: sub_FFF3BA87
; Address:  0xFFF3BA87 - 0xFFF3BA98 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2E5E3 (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF38822 (sub_FFF38814) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3BA87:
  ; XREF IN: 0xFFF2E5E3(Code_Near_Call), 0xFFF38822(Code_Near_Jump)
  FFF3BA87  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF3BA8D  5A41F209          movu.b  9F2h[r4], r1
  FFF3BA91  05EAFDFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3BA95  3842F6            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
