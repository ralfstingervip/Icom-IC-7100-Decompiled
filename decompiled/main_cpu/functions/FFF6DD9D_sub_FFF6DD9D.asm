; ============================================================================
; Function: sub_FFF6DD9D
; Address:  0xFFF6DD9D - 0xFFF6DDA4 (size=7 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF6D50B (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D61E (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6E87A (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6E9AB (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6F967 (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FA10 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FB96 (sub_FFF6FB92) [Code_Near_Call]
; ============================================================================

sub_FFF6DD9D:
  ; XREF IN: 0xFFF6D50B(Code_Near_Call), 0xFFF6D61E(Code_Near_Call), 0xFFF6E87A(Code_Near_Call), 0xFFF6E9AB(Code_Near_Call), 0xFFF6F967(Code_Near_Call), 0xFFF6FA10(Code_Near_Call), 0xFFF6FB96(Code_Near_Call)
  FFF6DD9D  FB1280260100      mov.l   #byte_12680, r1  ; XREF OUT: 0x00012680:byte_12680
  FFF6DDA3  02                rts
