; ============================================================================
; Function: sub_FFF1A551
; Address:  0xFFF1A551 - 0xFFF1A563 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C880 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF1A551:
  ; XREF IN: 0xFFF1C880(Code_Near_Call)
  FFF1A551  FB22CEAFF9FF      mov.l   #unk_FFF9AFCE, r2  ; XREF OUT: 0xFFF9AFCE:unk_FFF9AFCE
  FFF1A557  FB1259C10000      mov.l   #byte_C159, r1  ; XREF OUT: 0x0000C159:byte_C159
  FFF1A55D  75431E            mov.l   #1Eh, r3
  FFF1A560  7F8F              smovf
  FFF1A562  02                rts
