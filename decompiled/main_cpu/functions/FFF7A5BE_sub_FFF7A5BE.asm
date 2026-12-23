; ============================================================================
; Function: sub_FFF7A5BE
; Address:  0xFFF7A5BE - 0xFFF7A5C2 (size=4 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF5FF58 (sub_FFF5FF4D) [Code_Near_Call]
;   <- 0xFFF73B00 (sub_FFF73AF6) [Code_Near_Call]
;   <- 0xFFF73BE2 (sub_FFF73B60) [Code_Near_Call]
;   <- 0xFFF73CAF (sub_FFF73C46) [Code_Near_Call]
;   <- 0xFFF73D1C (sub_FFF73D10) [Code_Near_Call]
;   <- 0xFFF73D88 (sub_FFF73D6D) [Code_Near_Call]
;   <- 0xFFF7478D (sub_FFF7476F) [Code_Near_Call]
;   <- 0xFFF747E0 (sub_FFF7476F) [Code_Near_Call]
;   <- 0xFFF77F50 (sub_FFF77F19) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF71B6A (sub_FFF71B6A) [Code_Near_Jump]
; ============================================================================

sub_FFF7A5BE:
  ; XREF IN: 0xFFF5FF58(Code_Near_Call), 0xFFF73B00(Code_Near_Call), 0xFFF73BE2(Code_Near_Call), 0xFFF73CAF(Code_Near_Call), 0xFFF73D1C(Code_Near_Call), 0xFFF73D88(Code_Near_Call), 0xFFF7478D(Code_Near_Call), 0xFFF747E0(Code_Near_Call), ... (+1)
  FFF7A5BE  04AC75FF          bra.a   sub_FFF71B6A  ; XREF OUT: 0xFFF71B6A:sub_FFF71B6A
