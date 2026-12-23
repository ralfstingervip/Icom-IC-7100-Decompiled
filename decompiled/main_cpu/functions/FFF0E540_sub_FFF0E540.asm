; ============================================================================
; Function: sub_FFF0E540
; Address:  0xFFF0E540 - 0xFFF0E548 (size=8 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF054EB (sub_FFF054E1) [Code_Near_Call]
;   <- 0xFFF05502 (sub_FFF054E1) [Code_Near_Call]
;   <- 0xFFF0734E (sub_FFF07324) [Code_Near_Call]
;   <- 0xFFF0ACFE (sub_FFF0ACC8) [Code_Near_Call]
;   <- 0xFFF0E567 (sub_FFF0E55D) [Code_Near_Call]
;   <- 0xFFF0F9DB (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF227C0 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF2945F (sub_FFF29417) [Code_Near_Call]
;   <- 0xFFF2946D (sub_FFF29417) [Code_Near_Call]
;   <- 0xFFF3E587 (sub_FFF3E55A) [Code_Near_Call]
;   <- 0xFFF3F2FB (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF3F494 (sub_FFF3F446) [Code_Near_Call]
;   <- 0xFFF3F8C6 (sub_FFF3F8B9) [Code_Near_Call]
;   <- 0xFFF3FA6A (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF3FBD8 (sub_FFF3FBCE) [Code_Near_Call]
;   <- 0xFFF3FC7E (sub_FFF0D4AC) [Code_Near_Call]
;   <- 0xFFF3FD2E (sub_FFF0D4BC) [Code_Near_Call]
;   <- 0xFFF5092C (sub_FFF50928) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4F2 (sub_FFF0E4F2) [Code_Near_Jump]
; ============================================================================

sub_FFF0E540:
  ; XREF IN: 0xFFF054EB(Code_Near_Call), 0xFFF05502(Code_Near_Call), 0xFFF0734E(Code_Near_Call), 0xFFF0ACFE(Code_Near_Call), 0xFFF0E567(Code_Near_Call), 0xFFF0F9DB(Code_Near_Call), 0xFFF227C0(Code_Near_Call), 0xFFF2945F(Code_Near_Call), ... (+10)
  FFF0E540  FB226C060000      mov.l   #byte_66C, r2  ; XREF OUT: 0x0000066C:byte_66C
  FFF0E546  2EAC              bra.b   sub_FFF0E4F2  ; XREF OUT: 0xFFF0E4F2:sub_FFF0E4F2
