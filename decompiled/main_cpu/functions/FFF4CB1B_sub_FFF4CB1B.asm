; ============================================================================
; Function: sub_FFF4CB1B
; Address:  0xFFF4CB1B - 0xFFF4CB27 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C93B (sub_FFF1C924) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56FD5 (sub_FFF56FD5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Jump]
; ============================================================================

sub_FFF4CB1B:
  ; XREF IN: 0xFFF1C93B(Code_Near_Call)
  FFF4CB1B  6601              mov.l   #0, r1
  FFF4CB1D  05B8A400          bsr.a   sub_FFF56FD5  ; XREF OUT: 0xFFF56FD5:sub_FFF56FD5
  FFF4CB21  6601              mov.l   #0, r1
  FFF4CB23  04D824FF          bra.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
