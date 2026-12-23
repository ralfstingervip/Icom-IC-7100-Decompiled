; ============================================================================
; Function: sub_FFF42F64
; Address:  0xFFF42F64 - 0xFFF42F72 (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF05FC7 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06120 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF06631 (sub_FFF0661A) [Code_Near_Call]
;   <- 0xFFF06878 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF28E6A (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF290F9 (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF42E2D (sub_FFF42E2D) [Code_Near_Jump]
; ============================================================================

sub_FFF42F64:
  ; XREF IN: 0xFFF05FC7(Code_Near_Call), 0xFFF06120(Code_Near_Call), 0xFFF06631(Code_Near_Call), 0xFFF06878(Code_Near_Call), 0xFFF28E6A(Code_Near_Call), 0xFFF290F9(Code_Near_Call)
  FFF42F64  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFF42F69  F55140            btst    #1, 40h[r5].b
  FFF42F6C  FCDB12            scgeu.l r1
  FFF42F6F  38BEFE            bra.w   sub_FFF42E2D  ; XREF OUT: 0xFFF42E2D:sub_FFF42E2D
