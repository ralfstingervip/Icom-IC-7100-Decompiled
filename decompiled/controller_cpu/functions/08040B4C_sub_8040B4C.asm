; ============================================================================
; Function: sub_8040B4C
; Address:  0x08040B4C - 0x08040B54 (size=8 bytes, chunks=1)
; Callers (4):
;   <- 0x08041190 (sub_80410E0) [Code_Near_Call]
;   <- 0x08041688 (sub_8041510) [Code_Near_Call]
;   <- 0x08042EB8 (sub_8042D42) [Code_Near_Call]
;   <- 0x08043A32 (sub_8043A00) [Code_Near_Call]
; ============================================================================

sub_8040B4C:
  ; XREF IN: 0x08041190(Code_Near_Call), 0x08041688(Code_Near_Call), 0x08042EB8(Code_Near_Call), 0x08043A32(Code_Near_Call)
  08040B4C  62F30F22          BFI.W   R2, R2, #8, #8
  08040B50  62F31F42          BFI.W   R2, R2, #0x10, #0x10
