; ============================================================================
; Function: sub_FFF18C84
; Address:  0xFFF18C84 - 0xFFF18C93 (size=15 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF18E2C (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF36B13 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36BAD (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A412 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4E5 (sub_FFF3A24B) [Code_Near_Call]
; ============================================================================

sub_FFF18C84:
  ; XREF IN: 0xFFF18E2C(Code_Near_Call), 0xFFF36B13(Code_Near_Call), 0xFFF36BAD(Code_Near_Call), 0xFFF3A412(Code_Near_Call), 0xFFF3A4E5(Code_Near_Call)
  FFF18C84  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF18C8A  F55502            btst    #5, 2[r5].b
  FFF18C8D  FCDB52            scgeu.l r5
  FFF18C90  EF51              mov.l   r5, r1
  FFF18C92  02                rts
