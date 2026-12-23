; ============================================================================
; Function: sub_FFF5CFDB
; Address:  0xFFF5CFDB - 0xFFF5CFE5 (size=10 bytes, chunks=1)
; Callers (32):
;   <- 0xFFF0D3C8 (sub_FFF0D3B1) [Code_Near_Call]
;   <- 0xFFF0DC0F (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DF6D (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF65779 (sub_FFF654BE) [Code_Near_Call]
;   <- 0xFFF68DFB (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF68EC9 (sub_FFF68E05) [Code_Near_Call]
;   <- 0xFFF691D6 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF693DD (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69417 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69648 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69773 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69798 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6997C (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF699B2 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69B42 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69D78 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69E1E (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69E36 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF69F7C (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF69FCD (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF6A00D (sub_FFF69FD6) [Code_Near_Call]
;   <- 0xFFF6A08B (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A0F5 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A3C3 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A549 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A628 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A638 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A6C8 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A6DC (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A778 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A788 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A880 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF5CFDB:
  ; XREF IN: 0xFFF0D3C8(Code_Near_Call), 0xFFF0DC0F(Code_Near_Call), 0xFFF0DF6D(Code_Near_Call), 0xFFF65779(Code_Near_Call), 0xFFF68DFB(Code_Near_Call), 0xFFF68EC9(Code_Near_Call), 0xFFF691D6(Code_Near_Call), 0xFFF693DD(Code_Near_Call), ... (+24)
  FFF5CFDB  FB428B160100      mov.l   #byte_1168B, r4  ; XREF OUT: 0x0001168B:byte_1168B
  FFF5CFE1  F84400            mov.b   #0, [r4]
  FFF5CFE4  02                rts
