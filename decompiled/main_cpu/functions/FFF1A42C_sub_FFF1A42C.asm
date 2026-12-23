; ============================================================================
; Function: sub_FFF1A42C
; Address:  0xFFF1A42C - 0xFFF1A450 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD53 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A238 (sub_FFF1A238) [Code_Near_Call]
; ============================================================================

sub_FFF1A42C:
  ; XREF IN: 0xFFF1BD53(Code_Near_Call)
  FFF1A42C  390CFE            bsr.w   sub_FFF1A238  ; XREF OUT: 0xFFF1A238:sub_FFF1A238
  FFF1A42F  6605              mov.l   #0, r5
  FFF1A431  FB42EFAA0000      mov.l   #byte_AAEF, r4  ; XREF OUT: 0x0000AAEF:byte_AAEF
  FFF1A437  C345              mov.b   r5, [r4]
  FFF1A439  FB42F0AA0000      mov.l   #byte_AAF0, r4  ; XREF OUT: 0x0000AAF0:byte_AAF0
  FFF1A43F  C345              mov.b   r5, [r4]
  FFF1A441  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A447  F84401            mov.b   #1, [r4]
  FFF1A44A  FA45010100        mov.w   #0, 202h[r4]
  FFF1A44F  02                rts
