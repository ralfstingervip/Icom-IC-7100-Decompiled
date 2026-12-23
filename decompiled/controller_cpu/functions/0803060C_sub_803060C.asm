; ============================================================================
; Function: sub_803060C
; Address:  0x0803060C - 0x08030614 (size=8 bytes, chunks=1)
; Callers (10):
;   <- 0x080042A0 (sub_8004258) [Code_Near_Call]
;   <- 0x0800442C (sub_80043F2) [Code_Near_Call]
;   <- 0x080319BA (sub_8031886) [Code_Near_Call]
;   <- 0x08036B3C (sub_8036142) [Code_Near_Call]
;   <- 0x08036CC8 (sub_8036142) [Code_Near_Call]
;   <- 0x08037118 (sub_8036142) [Code_Near_Call]
;   <- 0x0803716A (sub_8036142) [Code_Near_Call]
;   <- 0x08038572 (sub_8036142) [Code_Near_Call]
;   <- 0x080385BA (sub_8036142) [Code_Near_Call]
;   <- 0x080587BA (sub_80587A8) [Code_Near_Call]
; ============================================================================

sub_803060C:
  ; XREF IN: 0x080042A0(Code_Near_Call), 0x0800442C(Code_Near_Call), 0x080319BA(Code_Near_Call), 0x08036B3C(Code_Near_Call), 0x08036CC8(Code_Near_Call), 0x08037118(Code_Near_Call), 0x0803716A(Code_Near_Call), 0x08038572(Code_Near_Call), ... (+2)
  0803060C  62F30F22          BFI.W   R2, R2, #8, #8
  08030610  62F31F42          BFI.W   R2, R2, #0x10, #0x10
