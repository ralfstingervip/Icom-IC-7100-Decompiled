; ============================================================================
; Function: sub_FFF52319
; Address:  0xFFF52319 - 0xFFF52343 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D515 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59A68 (sub_FFF59A68) [Code_Near_Call]
; ============================================================================

sub_FFF52319:
  ; XREF IN: 0xFFF0D515(Code_Near_Call)
  FFF52319  FB12EDEA0000      mov.l   #byte_EAED, r1  ; XREF OUT: 0x0000EAED:byte_EAED
  FFF5231F  FB22D3CE0000      mov.l   #byte_CED3, r2  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF52325  754371            mov.l   #71h, r3 ; 'q'
  FFF52328  7F8F              smovf
  FFF5232A  053E7700          bsr.a   sub_FFF59A68  ; XREF OUT: 0xFFF59A68:sub_FFF59A68
  FFF5232E  FB52B40D0000      mov.l   #byte_DB4, r5  ; XREF OUT: 0x00000DB4:byte_DB4
  FFF52334  E351              mov.l   r1, [r5]
  FFF52336  FB2299C70000      mov.l   #byte_C799, r2  ; XREF OUT: 0x0000C799:byte_C799
  FFF5233C  FB3A0807          mov.l   #708h, r3
  FFF52340  7F8F              smovf
  FFF52342  02                rts
