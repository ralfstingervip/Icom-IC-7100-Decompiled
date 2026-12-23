; ============================================================================
; Function: sub_FFF34B4B
; Address:  0xFFF34B4B - 0xFFF34B6D (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C037 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF34B4B:
  ; XREF IN: 0xFFF1C037(Code_Near_Call)
  FFF34B4B  FB424C340000      mov.l   #byte_344C, r4  ; XREF OUT: 0x0000344C:byte_344C
  FFF34B51  FB323C340000      mov.l   #byte_343C, r3  ; XREF OUT: 0x0000343C:byte_343C
  FFF34B57  F849FF7F          mov.w   #7FFFh, [r4]
  FFF34B5B  FB424E340000      mov.l   #byte_344E, r4  ; XREF OUT: 0x0000344E:byte_344E
  FFF34B61  F93A03FF7F        mov.l   #7FFFh, 0Ch[r3]
  FFF34B66  F84500            mov.w   #0, [r4]
  FFF34B69  F83401            mov.b   #1, [r3]
  FFF34B6C  02                rts
