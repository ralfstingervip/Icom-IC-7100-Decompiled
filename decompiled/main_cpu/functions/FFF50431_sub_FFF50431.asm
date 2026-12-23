; ============================================================================
; Function: sub_FFF50431
; Address:  0xFFF50431 - 0xFFF5044E (size=29 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF502AF (sub_FFF50296) [Code_Near_Jump]
;   <- 0xFFF5032C (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF50431:
  ; XREF IN: 0xFFF502AF(Code_Near_Jump), 0xFFF5032C(Code_Near_Call)
  FFF50431  6605              mov.l   #0, r5
  FFF50433  FB422AE90000      mov.l   #byte_E92A, r4  ; XREF OUT: 0x0000E92A:byte_E92A
  FFF50439  C345              mov.b   r5, [r4]
  FFF5043B  FB422BE90000      mov.l   #byte_E92B, r4  ; XREF OUT: 0x0000E92B:byte_E92B
  FFF50441  C345              mov.b   r5, [r4]
  FFF50443  FB520EE90000      mov.l   #byte_E90E, r5  ; XREF OUT: 0x0000E90E:byte_E90E
  FFF50449  F05F              bclr    #7, [r5].b
  FFF5044B  F05E              bclr    #6, [r5].b
  FFF5044D  02                rts
