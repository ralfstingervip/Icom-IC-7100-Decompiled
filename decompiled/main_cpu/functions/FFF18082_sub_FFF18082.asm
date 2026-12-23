; ============================================================================
; Function: sub_FFF18082
; Address:  0xFFF18082 - 0xFFF180A2 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BCA0 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3CCEA (sub_FFF3CCEA) [Code_Near_Jump]
;   <- 0xFFF43552 (sub_FFF43542) [Code_Near_Jump]
; ============================================================================

sub_FFF18082:
  ; XREF IN: 0xFFF1BCA0(Code_Near_Call), 0xFFF3CCEA(Code_Near_Jump), 0xFFF43552(Code_Near_Jump)
  FFF18082  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF18088  5A556901          movu.b  169h[r5], r5
  FFF1808C  FB32D02C0000      mov.l   #byte_2CD0, r3  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF18092  06CC35            mul     [r3].uw, r5
  FFF18095  FD74950A          divu    #0Ah, r5
  FFF18099  FB42CC2C0000      mov.l   #byte_2CCC, r4  ; XREF OUT: 0x00002CCC:byte_2CCC
  FFF1809F  D345              mov.w   r5, [r4]
  FFF180A1  02                rts
