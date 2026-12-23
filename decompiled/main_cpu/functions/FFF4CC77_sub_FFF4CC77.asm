; ============================================================================
; Function: sub_FFF4CC77
; Address:  0xFFF4CC77 - 0xFFF4CC86 (size=15 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF341EE (sub_FFF341EE) [Code_Near_Call]
;   <- 0xFFF4CD9B (sub_FFF4CD86) [Code_Near_Call]
;   <- 0xFFF4CE4F (sub_FFF4CE38) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Jump]
; ============================================================================

sub_FFF4CC77:
  ; XREF IN: 0xFFF341EE(Code_Near_Call), 0xFFF4CD9B(Code_Near_Call), 0xFFF4CE4F(Code_Near_Call)
  FFF4CC77  6601              mov.l   #0, r1
  FFF4CC79  397005            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CC7C  391306            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CC7F  39AB0B            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CC82  046823FF          bra.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
