; ============================================================================
; Function: sub_FFF23764
; Address:  0xFFF23764 - 0xFFF23770 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1012E (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF23730 (sub_FFF23720) [Code_Near_Call]
;   <- 0xFFF27D95 (sub_FFF27D6B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E61E (sub_FFF0E61E) [Code_Near_Jump]
; ============================================================================

sub_FFF23764:
  ; XREF IN: 0xFFF1012E(Code_Near_Call), 0xFFF23730(Code_Near_Call), 0xFFF27D95(Code_Near_Call)
  FFF23764  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF2376A  5852              movu.b  [r5], r2
  FFF2376C  04B2AEFE          bra.a   sub_FFF0E61E  ; XREF OUT: 0xFFF0E61E:sub_FFF0E61E
