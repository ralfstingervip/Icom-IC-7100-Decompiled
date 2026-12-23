; ============================================================================
; Function: sub_FFF17626
; Address:  0xFFF17626 - 0xFFF17632 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1CEE2 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28FCE (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF29245 (sub_FFF29139) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4E661 (sub_FFF4E661) [Code_Near_Call]
;   -> 0xFFF1443A (sub_FFF1443A) [Code_Near_Call]
;   -> 0xFFF182B7 (sub_FFF182B7) [Code_Near_Jump]
; ============================================================================

sub_FFF17626:
  ; XREF IN: 0xFFF1CEE2(Code_Near_Call), 0xFFF28FCE(Code_Near_Call), 0xFFF29245(Code_Near_Call)
  FFF17626  053B7003          bsr.a   sub_FFF4E661  ; XREF OUT: 0xFFF4E661:sub_FFF4E661
  FFF1762A  0510CEFF          bsr.a   sub_FFF1443A  ; XREF OUT: 0xFFF1443A:sub_FFF1443A
  FFF1762E  04890C00          bra.a   sub_FFF182B7  ; XREF OUT: 0xFFF182B7:sub_FFF182B7
