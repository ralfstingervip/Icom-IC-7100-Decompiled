; ============================================================================
; Function: sub_FFF5EB40
; Address:  0xFFF5EB40 - 0xFFF5EB51 (size=17 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF69537 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69723 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6B689 (sub_FFF6B639) [Code_Near_Jump]
;   <- 0xFFF6B6D9 (sub_FFF6B68D) [Code_Near_Call]
;   <- 0xFFF6BCA2 (sub_FFF6BC85) [Code_Near_Call]
; ============================================================================

sub_FFF5EB40:
  ; XREF IN: 0xFFF69537(Code_Near_Call), 0xFFF69723(Code_Near_Call), 0xFFF6B689(Code_Near_Jump), 0xFFF6B6D9(Code_Near_Call), 0xFFF6BCA2(Code_Near_Call)
  FFF5EB40  FB523A690000      mov.l   #byte_693A, r5  ; XREF OUT: 0x0000693A:byte_693A
  FFF5EB46  D351              mov.w   r1, [r5]
  FFF5EB48  FB523C690000      mov.l   #byte_693C, r5  ; XREF OUT: 0x0000693C:byte_693C
  FFF5EB4E  D352              mov.w   r2, [r5]
  FFF5EB50  02                rts
