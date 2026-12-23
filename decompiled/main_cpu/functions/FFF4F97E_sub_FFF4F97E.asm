; ============================================================================
; Function: sub_FFF4F97E
; Address:  0xFFF4F97E - 0xFFF4F987 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4D5BE (sub_FFF4D5BC) [Code_Near_Call]
;   <- 0xFFF4D5CF (sub_FFF4D5CD) [Code_Near_Call]
;   <- 0xFFF4D5E0 (sub_FFF4D5DE) [Code_Near_Call]
;   <- 0xFFF4D5F3 (sub_FFF4D5EF) [Code_Near_Call]
;   <- 0xFFF4D61B (sub_FFF4D617) [Code_Near_Call]
; ============================================================================

sub_FFF4F97E:
  ; XREF IN: 0xFFF4D5BE(Code_Near_Call), 0xFFF4D5CF(Code_Near_Call), 0xFFF4D5E0(Code_Near_Call), 0xFFF4D5F3(Code_Near_Call), 0xFFF4D61B(Code_Near_Call)
  FFF4F97E  FB52443E0000      mov.l   #byte_3E44, r5  ; XREF OUT: 0x00003E44:byte_3E44
  FFF4F984  EC51              mov.l   [r5], r1
  FFF4F986  02                rts
