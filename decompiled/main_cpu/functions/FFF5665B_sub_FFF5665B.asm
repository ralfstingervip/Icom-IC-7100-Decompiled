; ============================================================================
; Function: sub_FFF5665B
; Address:  0xFFF5665B - 0xFFF5666E (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BC04 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF56E38 (sub_FFF56E38) [Code_Near_Call]
;   -> 0xFFF56DD3 (sub_FFF56DD3) [Code_Near_Call]
;   -> 0xFFF5683D (sub_FFF5683D) [Code_Near_Jump]
; ============================================================================

sub_FFF5665B:
  ; XREF IN: 0xFFF2BC04(Code_Near_Call)
  FFF5665B  5F11              movu.w  r1, r1
  FFF5665D  39DB07            bsr.w   sub_FFF56E38  ; XREF OUT: 0xFFF56E38:sub_FFF56E38
  FFF56660  EF12              mov.l   r1, r2
  FFF56662  FB12C5420000      mov.l   #byte_42C5, r1  ; XREF OUT: 0x000042C5:byte_42C5
  FFF56668  396B07            bsr.w   sub_FFF56DD3  ; XREF OUT: 0xFFF56DD3:sub_FFF56DD3
  FFF5666B  38D201            bra.w   sub_FFF5683D  ; XREF OUT: 0xFFF5683D:sub_FFF5683D
