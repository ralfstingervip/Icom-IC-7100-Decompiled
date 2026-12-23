; ============================================================================
; Function: sub_FFF56CD2
; Address:  0xFFF56CD2 - 0xFFF56CE8 (size=22 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF1F5FF (sub_FFF1F5EE) [Code_Near_Call]
;   <- 0xFFF2024B (sub_FFF20231) [Code_Near_Call]
;   <- 0xFFF20287 (sub_FFF2026D) [Code_Near_Call]
;   <- 0xFFF20368 (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF20A50 (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF21F9E (sub_FFF21F5D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5A839 (sub_FFF5A839) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Jump]
; ============================================================================

sub_FFF56CD2:
  ; XREF IN: 0xFFF1F5FF(Code_Near_Call), 0xFFF2024B(Code_Near_Call), 0xFFF20287(Code_Near_Call), 0xFFF20368(Code_Near_Call), 0xFFF20A50(Code_Near_Call), 0xFFF21F9E(Code_Near_Call)
  FFF56CD2  6601              mov.l   #0, r1
  FFF56CD4  05653B00          bsr.a   sub_FFF5A839  ; XREF OUT: 0xFFF5A839:sub_FFF5A839
  FFF56CD8  051283FE          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF56CDC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF56CE2  B959              movu.w  0Ah[r5], r1
  FFF56CE4  04D61AFD          bra.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
